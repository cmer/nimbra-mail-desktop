//! Backdrop blur for the translucent sidebar.
//!
//! GPUI's `WindowBackgroundAppearance::Blurred` makes the window transparent, but on
//! current macOS its effect view no longer blurs what is behind the window. This asks the
//! window server for the blur directly, the same call GPUI itself uses on older macOS.
//! It is a private (but long-stable) API, so treat it as a prototype-only measure.

#[cfg(target_os = "macos")]
pub fn apply(window: &gpui::Window, radius: i64) {
    use objc2::msg_send;
    use objc2::runtime::AnyObject;

    #[link(name = "CoreGraphics", kind = "framework")]
    unsafe extern "C" {
        fn CGSMainConnectionID() -> *mut AnyObject;
        fn CGSSetWindowBackgroundBlurRadius(
            connection: *mut AnyObject,
            window_number: isize,
            radius: i64,
        ) -> i32;
    }

    let Some(ns_window) = crate::appkit::ns_window(window) else {
        return;
    };
    // SAFETY: a live NSWindow, and we are on the main thread (GPUI only hands out `&Window`
    // there).
    unsafe {
        let number: isize = msg_send![ns_window, windowNumber];
        CGSSetWindowBackgroundBlurRadius(CGSMainConnectionID(), number, radius);
    }
}

#[cfg(not(target_os = "macos"))]
pub fn apply(_window: &gpui::Window, _radius: i64) {}

/// Removes the outline and shadow macOS draws around a window. Used for the pop-ups
/// (menus, tooltips), transparent windows that draw their own panel and shadow: the
/// system's would show as a second, larger rounded frame around it.
///
/// GPUI makes a window without a titlebar a titled one with its content under the bar, and
/// macOS 26 draws a light rim along a titled window's top edge even with no shadow: over
/// the list it showed as a stray line above a tooltip. A pop-up panel is borderless (it
/// keeps `NonactivatingPanel`; GPUI's panel can still become the key window).
#[cfg(target_os = "macos")]
pub fn no_window_shadow(window: &gpui::Window) {
    use objc2::msg_send;
    use objc2::runtime::AnyObject;

    /// `NSWindowStyleMaskNonactivatingPanel`; borderless is no bits at all.
    const NONACTIVATING_PANEL: usize = 1 << 7;

    if let Some(ns_window) = crate::appkit::ns_window(window) {
        // SAFETY: a live NSWindow, on the main thread.
        unsafe {
            let _: () = msg_send![ns_window, setHasShadow: false];
            let mask: usize = msg_send![ns_window, styleMask];
            let responder: *mut AnyObject = msg_send![ns_window, firstResponder];
            if !responder.is_null() {
                let _: *mut AnyObject = msg_send![responder, retain];
            }
            let _: () = msg_send![ns_window, setStyleMask: mask & NONACTIVATING_PANEL];
            // Stripping `Titled` resets `firstResponder` from GPUI's view to the panel,
            // which makes AppKit's `-[NSWindow keyDown:]` re-run `performKeyEquivalent:`
            // on function keys (arrows, Esc) instead of letting GPUI deduplicate `keyDown:`.
            if !responder.is_null() {
                let current: *mut AnyObject = msg_send![ns_window, firstResponder];
                if current != responder {
                    let _: bool = msg_send![ns_window, makeFirstResponder: responder];
                }
                let _: () = msg_send![responder, release];
            }
        }
    }
}

#[cfg(not(target_os = "macos"))]
pub fn no_window_shadow(_window: &gpui::Window) {}

/// Lets the window follow the pointer when Nimbra is not the app in front: hovers and the
/// pointer's shape change at once, as in other apps, rather than after a first click.
/// macOS sends a window's pointer moves only while it is the key window of the active app;
/// a tracking area that is active always sends them whatever is in front (as GPUI does for
/// its pop-ups).
#[cfg(target_os = "macos")]
pub fn track_pointer_always(window: &gpui::Window) {
    use objc2::runtime::AnyObject;
    use objc2::{class, msg_send};

    // NSTrackingMouseEnteredAndExited | NSTrackingMouseMoved | NSTrackingActiveAlways |
    // NSTrackingInVisibleRect: the whole view, whatever app is active.
    const OPTIONS: usize = 0x01 | 0x02 | 0x80 | 0x200;

    let Some(view) = crate::appkit::ns_view(window) else {
        return;
    };
    // SAFETY: main thread; `view` is this window's live content view (GPUI's, which
    // handles `mouseMoved:` and `mouseExited:`), and it retains the area it is given.
    unsafe {
        let area: *mut AnyObject = msg_send![class!(NSTrackingArea), alloc];
        let none = crate::appkit::NSRect::default();
        let nil: *mut AnyObject = std::ptr::null_mut();
        let area: *mut AnyObject = msg_send![area,
            initWithRect: none, options: OPTIONS, owner: view, userInfo: nil];
        if area.is_null() {
            return;
        }
        let _: () = msg_send![view, addTrackingArea: area];
        let _: () = msg_send![area, release];
    }
}

#[cfg(not(target_os = "macos"))]
pub fn track_pointer_always(_window: &gpui::Window) {}

/// True while a mouse button is held down somewhere outside this window's content, leaving
/// out a `margin` of transparent edge. The menu pop-up polls this to close on any outside
/// click, including clicks that land on the email's native web view or on another app,
/// which never reach the app's own event handling.
#[cfg(target_os = "macos")]
pub fn mouse_pressed_outside(window: &gpui::Window, margin: f64) -> bool {
    use crate::appkit::{NSPoint, NSRect};
    use objc2::{class, msg_send};

    // SAFETY: main thread; a live NSWindow; both calls on NSEvent are class methods that
    // only read the current mouse state.
    unsafe {
        let buttons: usize = msg_send![class!(NSEvent), pressedMouseButtons];
        if buttons == 0 {
            return false;
        }
        let Some(ns_window) = crate::appkit::ns_window(window) else {
            return false;
        };
        let frame: NSRect = msg_send![ns_window, frame];
        let mouse: NSPoint = msg_send![class!(NSEvent), mouseLocation];
        let inside = mouse.x >= frame.origin.x + margin
            && mouse.x <= frame.origin.x + frame.size.width - margin
            && mouse.y >= frame.origin.y + margin
            && mouse.y <= frame.origin.y + frame.size.height - margin;
        !inside
    }
}

#[cfg(target_os = "linux")]
pub fn mouse_pressed_outside(window: &gpui::Window, margin: f64) -> bool {
    let Some((x, y, true)) = crate::x11::pointer() else {
        return false;
    };
    let Some((left, top, width, height)) = crate::x11::frame(window) else {
        return false;
    };
    // The margin is in points; the frame in X11 pixels.
    let m = (margin * f64::from(window.scale_factor())).round() as i32;
    let inside = x >= left + m && x <= left + width - m && y >= top + m && y <= top + height - m;
    !inside
}

#[cfg(target_os = "windows")]
pub fn mouse_pressed_outside(window: &gpui::Window, margin: f64) -> bool {
    use raw_window_handle::{HasWindowHandle, RawWindowHandle};
    use windows::Win32::Foundation::{HWND, POINT, RECT};
    use windows::Win32::UI::WindowsAndMessaging::{GetCursorPos, GetWindowRect};

    if !mouse_down() {
        return false;
    }
    let Ok(handle) = HasWindowHandle::window_handle(window) else {
        return false;
    };
    let RawWindowHandle::Win32(handle) = handle.as_raw() else {
        return false;
    };
    let hwnd = HWND(handle.hwnd.get() as *mut _);
    let (mut mouse, mut frame) = (POINT::default(), RECT::default());
    // SAFETY: the live window's own handle; both calls only fill the values given.
    if unsafe { GetCursorPos(&mut mouse).and_then(|()| GetWindowRect(hwnd, &mut frame)) }.is_err() {
        return false;
    }
    // The margin is in points; the frame in the screen's pixels.
    let m = (margin * f64::from(window.scale_factor())).round() as i32;
    let inside = (frame.left + m..=frame.right - m).contains(&mouse.x)
        && (frame.top + m..=frame.bottom - m).contains(&mouse.y);
    !inside
}

#[cfg(not(any(target_os = "macos", target_os = "linux", target_os = "windows")))]
pub fn mouse_pressed_outside(_window: &gpui::Window, _margin: f64) -> bool {
    false
}

/// True while any mouse button is held down.
#[cfg(target_os = "macos")]
pub fn mouse_down() -> bool {
    use objc2::{class, msg_send};
    // SAFETY: a class method that only reads the current mouse state.
    let buttons: usize = unsafe { msg_send![class!(NSEvent), pressedMouseButtons] };
    buttons != 0
}

#[cfg(target_os = "linux")]
pub fn mouse_down() -> bool {
    crate::x11::pointer().is_some_and(|(_, _, down)| down)
}

#[cfg(target_os = "windows")]
pub fn mouse_down() -> bool {
    use windows::Win32::UI::Input::KeyboardAndMouse::{
        GetAsyncKeyState, VK_LBUTTON, VK_MBUTTON, VK_RBUTTON,
    };
    // The high bit: held down now.
    [VK_LBUTTON, VK_RBUTTON, VK_MBUTTON]
        .iter()
        // SAFETY: only reads the button's state.
        .any(|key| unsafe { GetAsyncKeyState(i32::from(key.0)) } as u16 & 0x8000 != 0)
}

#[cfg(not(any(target_os = "macos", target_os = "linux", target_os = "windows")))]
pub fn mouse_down() -> bool {
    false
}

/// Hides or shows a window without closing it (macOS `orderOut:` / `makeKeyAndOrderFront:`).
/// Closing the main window with ⌘W or the red button hides it, so Nimbra keeps checking for
/// mail in the background, as Mail and other macOS mail apps do.
#[cfg(target_os = "macos")]
pub fn set_visible(window: &gpui::Window, visible: bool) {
    use objc2::runtime::AnyObject;
    use objc2::{class, msg_send};

    let Some(ns_window) = crate::appkit::ns_window(window) else {
        return;
    };
    // SAFETY: main thread; a live NSWindow.
    unsafe {
        let nil: *mut AnyObject = std::ptr::null_mut();
        if visible {
            let _: () = msg_send![ns_window, makeKeyAndOrderFront: nil];
            let app: *mut AnyObject = msg_send![class!(NSApplication), sharedApplication];
            let _: () = msg_send![app, activateIgnoringOtherApps: true];
        } else {
            let _: () = msg_send![ns_window, orderOut: nil];
        }
    }
}

/// On Windows a window is hidden only to the tray (`tray::put_away`), and out of the
/// taskbar with it. Shown, it comes back, restored if minimized and brought to the front,
/// as after a click on a notification.
#[cfg(target_os = "windows")]
pub fn set_visible(window: &gpui::Window, visible: bool) {
    use raw_window_handle::{HasWindowHandle, RawWindowHandle};
    use windows::Win32::Foundation::HWND;
    use windows::Win32::UI::WindowsAndMessaging::{
        IsIconic, IsWindowVisible, SW_HIDE, SW_RESTORE, SW_SHOW, ShowWindow,
    };
    let Ok(handle) = HasWindowHandle::window_handle(window) else {
        return;
    };
    let RawWindowHandle::Win32(handle) = handle.as_raw() else {
        return;
    };
    let hwnd = HWND(handle.hwnd.get() as *mut _);
    // SAFETY: the live window's own handle, on the main thread.
    unsafe {
        if !visible {
            let _ = ShowWindow(hwnd, SW_HIDE);
            return;
        }
        if !IsWindowVisible(hwnd).as_bool() {
            let _ = ShowWindow(hwnd, SW_SHOW);
        }
        if IsIconic(hwnd).as_bool() {
            let _ = ShowWindow(hwnd, SW_RESTORE);
        }
    }
    // To the front through GPUI, not `SetForegroundWindow` alone: Windows refuses that to a
    // process nobody just clicked or typed in (a click on a toast starts a second Nimbra,
    // not this one), and only flashes the taskbar button. GPUI first presses and lets go
    // of Alt for it, which Windows takes as this process's input.
    window.activate_window();
}

/// On Linux too only showing is asked for (closing the window quits, as on Windows):
/// brought to the front, and out of the taskbar if minimized.
#[cfg(target_os = "linux")]
pub fn set_visible(window: &gpui::Window, visible: bool) {
    if visible {
        // With the token of what brought it forward, if there is one (`activation`).
        crate::activation::bring_forward(window);
    }
}

#[cfg(not(any(target_os = "macos", target_os = "windows", target_os = "linux")))]
pub fn set_visible(_window: &gpui::Window, _visible: bool) {}

/// Sets a window's opacity (0 to 1) as a whole. A window at 0 is still drawn and laid out,
/// as one on screen is, but not seen: a message window waits so until its emails are drawn
/// (`message_window`), and then shows whole.
#[cfg(target_os = "macos")]
pub fn set_alpha(window: &gpui::Window, alpha: f64) {
    use objc2::msg_send;

    if let Some(ns_window) = crate::appkit::ns_window(window) {
        // SAFETY: main thread; a live NSWindow.
        unsafe {
            let _: () = msg_send![ns_window, setAlphaValue: alpha];
        }
    }
}

#[cfg(not(target_os = "macos"))]
pub fn set_alpha(_window: &gpui::Window, _alpha: f64) {}

/// The window is out: not hidden (see `set_visible`) and not minimized to the Dock.
#[cfg(target_os = "macos")]
pub fn is_visible(window: &gpui::Window) -> bool {
    use objc2::msg_send;

    let Some(ns_window) = crate::appkit::ns_window(window) else {
        return true;
    };
    // SAFETY: main thread; a live NSWindow.
    unsafe {
        let visible: bool = msg_send![ns_window, isVisible];
        visible
    }
}

#[cfg(not(target_os = "macos"))]
pub fn is_visible(_window: &gpui::Window) -> bool {
    true
}

/// Screen geometry for the tooltips' windows, in AppKit's own coordinates (from the bottom
/// left, across all displays).
#[cfg(target_os = "macos")]
mod screen {
    use crate::appkit::{NSPoint, NSRect, ns_window};
    use objc2::{class, msg_send};

    /// A point in `window` (design points, see `ui::zoom`) on the screen.
    pub fn screen_point(window: &gpui::Window, x: f32, y: f32) -> Option<(f64, f64)> {
        let ns_window = ns_window(window)?;
        let zoom = crate::ui::zoom();
        // SAFETY: a getter on a live NSWindow, main thread.
        let frame: NSRect = unsafe { msg_send![ns_window, frame] };
        Some((
            frame.origin.x + f64::from(x * zoom),
            frame.origin.y + frame.size.height - f64::from(y * zoom),
        ))
    }

    /// Puts the window's top left corner there.
    pub fn move_to(window: &gpui::Window, (x, y): (f64, f64)) {
        if let Some(ns_window) = ns_window(window) {
            // SAFETY: a live NSWindow, main thread.
            unsafe {
                let _: () = msg_send![ns_window, setFrameTopLeftPoint: NSPoint { x, y }];
            }
        }
    }

    /// The window takes no mouse at all: clicks and hovers reach what is under it.
    pub fn click_through(window: &gpui::Window) {
        if let Some(ns_window) = ns_window(window) {
            // SAFETY: a live NSWindow, main thread.
            unsafe {
                let _: () = msg_send![ns_window, setIgnoresMouseEvents: true];
            }
        }
    }

    pub fn screen_pointer() -> (f64, f64) {
        // SAFETY: a class method that only reads the pointer's position.
        let at: NSPoint = unsafe { msg_send![class!(NSEvent), mouseLocation] };
        (at.x, at.y)
    }
}

/// Windows: a tooltip's window opens where it goes (`tooltip`), so only the pointer and
/// click-through are here.
#[cfg(target_os = "windows")]
mod screen {
    use raw_window_handle::{HasWindowHandle, RawWindowHandle};
    use windows::Win32::Foundation::{COLORREF, HWND, POINT};
    use windows::Win32::Graphics::Gdi::{MONITOR_DEFAULTTONEAREST, MonitorFromPoint};
    use windows::Win32::UI::HiDpi::{GetDpiForMonitor, MDT_EFFECTIVE_DPI};
    use windows::Win32::UI::WindowsAndMessaging::{
        GWL_EXSTYLE, GetCursorPos, GetWindowLongPtrW, LWA_ALPHA, SetLayeredWindowAttributes,
        SetWindowLongPtrW, WS_EX_LAYERED, WS_EX_NOACTIVATE, WS_EX_TRANSPARENT,
    };

    pub fn screen_point(_window: &gpui::Window, _x: f32, _y: f32) -> Option<(f64, f64)> {
        None
    }
    pub fn move_to(_window: &gpui::Window, _to: (f64, f64)) {}

    /// The window takes no mouse at all: clicks and hovers reach what is under it. Windows
    /// passes the pointer through a top-level window only when it is layered and
    /// transparent; a layered window shows only once given its opacity, here all of it.
    pub fn click_through(window: &gpui::Window) {
        let Ok(handle) = HasWindowHandle::window_handle(window) else {
            return;
        };
        let RawWindowHandle::Win32(handle) = handle.as_raw() else {
            return;
        };
        let hwnd = HWND(handle.hwnd.get() as *mut _);
        // SAFETY: the live window's own handle, on the main thread.
        unsafe {
            let style = GetWindowLongPtrW(hwnd, GWL_EXSTYLE);
            let through = (WS_EX_LAYERED.0 | WS_EX_TRANSPARENT.0 | WS_EX_NOACTIVATE.0) as isize;
            SetWindowLongPtrW(hwnd, GWL_EXSTYLE, style | through);
            let _ = SetLayeredWindowAttributes(hwnd, COLORREF(0), 255, LWA_ALPHA);
        }
    }

    /// The pointer in points, by the scale of the display it is on. Only ever compared with
    /// itself a moment before (how far it went), so the origin does not matter.
    pub fn screen_pointer() -> (f64, f64) {
        let mut at = POINT::default();
        // SAFETY: only fills the point given.
        if unsafe { GetCursorPos(&mut at) }.is_err() {
            return (0., 0.);
        }
        let (mut dpi, mut _dpi_y) = (96u32, 96u32);
        // SAFETY: plain queries; the monitor is the nearest one, never null.
        unsafe {
            let monitor = MonitorFromPoint(at, MONITOR_DEFAULTTONEAREST);
            let _ = GetDpiForMonitor(monitor, MDT_EFFECTIVE_DPI, &mut dpi, &mut _dpi_y);
        }
        let scale = f64::from(dpi.max(1)) / 96.;
        (f64::from(at.x) / scale, f64::from(at.y) / scale)
    }
}

#[cfg(not(any(target_os = "macos", target_os = "windows")))]
mod screen {
    pub fn screen_point(_window: &gpui::Window, _x: f32, _y: f32) -> Option<(f64, f64)> {
        None
    }
    pub fn move_to(_window: &gpui::Window, _to: (f64, f64)) {}
    pub fn click_through(_window: &gpui::Window) {}
    pub fn screen_pointer() -> (f64, f64) {
        (0., 0.)
    }
}

pub use screen::{click_through, move_to, screen_point, screen_pointer};
