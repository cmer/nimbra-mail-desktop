# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Bu { -device } üzerinde
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = Başka bir hizmet
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Bu { -device } üzerinde

## Settings › AI

settings-tab-ai = Yapay Zekâ
settings-ai-on = Yazma yardımı
settings-ai-on-detail = Seçtiğiniz bir modelden özetler, çeviriler ve düzenlemeler. Nimbra’nın kendi sunucusu yoktur: istekler yalnızca aşağıda seçtiğiniz yere gider.
settings-ai-missing-model = Aşağıdan bir model seçin. O zamana kadar Yazma yardımı postalarınızda gizli kalır.
settings-ai-missing-key = API anahtarınızı aşağıya ekleyin. O zamana kadar Yazma yardımı postalarınızda gizli kalır.
settings-ai-missing-program = Program, Nimbra’nın baktığı yerde kurulu değil. Kurup oturum açın ya da başka bir sağlayıcı seçin. O zamana kadar Yazma yardımı postalarınızda gizli kalır.
settings-ai-missing-address = Bu adres kullanılamaz: https ya da localhost’a düz http gerekir. Düzeltilene kadar Yazma yardımı postalarınızda gizli kalır.
settings-ai-provider = İsteklerin gideceği yer
settings-ai-provider-label = Sağlayıcı
settings-ai-stays-local = Bu { -device } üzerinde kalır: postalarınız hiçbir yere gönderilmez.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Sorduğunuz postayı kendi koşulları altında şu sağlayıcıya gönderir: { $provider }.
settings-ai-voice = Benim gibi yaz
settings-ai-voice-detail-local = Yazdıkları size benzesin diye modele gönderdiğiniz en fazla 10 e-postayı gösterir. Bu { -device } üzerinde kalırlar.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Yazdıkları size benzesin diye modele gönderdiğiniz en fazla 10 e-postayı gösterir. İsteğinizle birlikte şu sağlayıcıya gönderilirler: { $provider }.
settings-ai-address = Adres
settings-ai-address-local-detail = Ollama, LM Studio, llama.cpp veya Jan’ın bu { -device } üzerinde dinlediği adres.
settings-ai-address-detail = Hizmetin https:// ile başlayan, OpenAI uyumlu adresi.
settings-ai-address-invalid = Bir https:// adresi ya da bu { -device } üzerinde bir http:// adresi kullanın.
settings-ai-detecting = Ollama ve LM Studio aranıyor…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Şu anda çalışıyor: { $runtimes }
settings-ai-detected-none = Bilinen adreslerde çalışan bir şey yok.
settings-ai-install-hint = Ollama veya LM Studio’yu kurun, ardından qwen3.5:9b ya da gemma4:12b gibi bir model indirin.
settings-ai-key = API anahtarı
settings-ai-key-placeholder = API anahtarınızı yapıştırın
settings-ai-key-detail = { -secrets } içinde saklanır, bir daha gösterilmez.
settings-ai-key-optional = Yalnızca hizmet isterse. { -secrets } içinde saklanır.
settings-ai-key-saved = { -secrets } içine kaydedildi.
settings-ai-key-save = Kaydet
settings-ai-key-forget = Kaldır
settings-ai-model = Model
settings-ai-model-default = Varsayılan
settings-ai-model-detail = Bu sağlayıcının size sunduğu modeller.
settings-ai-models-loading = Modeller yükleniyor…
settings-ai-models-unavailable = Model yok
settings-ai-models-none = Hiç model sunmuyor.
settings-ai-models-none-local = Henüz model yok. Bir model indirin, sonra Yenile’ye basın.
settings-ai-models-no-runtime = Çalışan bir şey yok. Ollama veya LM Studio’yu başlatın, sonra Yenile’ye basın.
settings-ai-models-no-key = Önce API anahtarınızı kaydedin.
settings-ai-models-refused = Anahtar reddedildi.
settings-ai-refresh = Yenile
settings-ai-limit = Yanıt uzunluğu sınırı
settings-ai-limit-detail = Bir modelin tek bir yanıtta yazabileceği en fazla token sayısı, düşünmesi de dahil. Yanıtlar bitmeden duruyorsa artırın.
settings-ai-cli-program = Program
settings-ai-cli-missing = Bulunamadı. Kurun ve oturum açın, sonra burayı yeniden açın.
settings-ai-cli-model-detail = Varsayılan, Claude Code’un seçtiği modeldir. Diğerleri her zaman kendi türünün en yeni modelidir.
settings-ai-codex-model-detail = Codex’in sizin için seçtiği model.
settings-ai-claude-code-note = Kendi Claude Code’unuz üzerinden, Claude planınızla ve Anthropic’in koşulları altında çalışır. Nimbra oturum bilginizi asla okumaz ve ona hiçbir araç vermez.
settings-ai-codex-note = Kendi Codex’iniz üzerinden, ChatGPT planınız ya da anahtarınızla ve OpenAI’ın koşulları altında çalışır. Nimbra oturum bilginizi asla okumaz ve bir araç kullanmaya çalışırsa onu durdurur.
settings-ai-gemini-note = Faturalandırması açık bir Cloud projesinden Google AI Studio’da anahtar alın. Google’ın ücretsiz katmanında gönderdikleriniz Google’ın ürünlerini geliştirmek için kullanılabilir ve inceleyiciler tarafından okunabilir.
settings-ai-antigravity-model-detail = Antigravity’nizin sunduğu modeller. Varsayılan, onun kendi seçtiği modeldir.
settings-ai-antigravity-note = Kendi Antigravity’niz üzerinden, Google hesabınız ya da anahtarınızla ve Google’ın koşulları altında çalışır. Nimbra oturum bilginizi asla okumaz ve bir araç kullanmaya çalışırsa onu durdurur. 1.5.1 veya daha yeni bir sürüm gerekir.
settings-ai-try = Deneyin
settings-ai-try-detail = Yanıt verdiğini görmek için kısa bir cümleyi düzeltir.
settings-ai-try-button = Dene
settings-ai-try-running = Soruluyor…
# { $answer }: the model's answer.
settings-ai-try-worked = Çalışıyor: “{ $answer }”
settings-ai-facts = Nasıl çalışır
settings-ai-fact-server = Nimbra’nın bir yapay zekâ hizmeti ya da arada bir sunucusu yoktur: kendi anahtarınız ya da oturumunuzla, doğrudan seçtiğiniz sağlayıcıyla konuşur.
settings-ai-fact-review = Bir model hiçbir şeyi göndermez, taşımaz ya da değiştirmez. Her yanıtı önce siz görür, neyin kalacağını siz seçersiniz.
settings-ai-fact-tools = Modeller yalnızca sorduğunuz metni alır, başka hiçbir şeyi değil: ne araç, ne dosya, ne de başka posta.

## The reader's card

ai-card-summary = Özet
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Çeviri · { $language }
ai-card-thinking = Düşünüyor…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] { $count } e-postanız örnek alındı
   *[other] { $count } e-postanız örnek alındı
}
ai-card-copy = Kopyala
ai-card-again = Yeniden dene
ai-card-close = Kapat
ai-card-open-settings = Ayarlar’ı aç
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Bu, görüşmeyi kendi koşulları altında şu sağlayıcıya gönderir: { $provider }. Bu yalnızca bir kez sorulur.
ai-card-continue = Devam
ai-card-cancel = Vazgeç
ai-menu-summarize = Özetle
ai-menu-translate = İletiyi çevir
ai-menu-translate-to = Şu dile çevir…
ai-language-search = Dil ara
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = “{ $language }” diline çevir
ai-review-go = Başla

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Yazma yardımı
ai-menu-write = Yaz…
ai-menu-reply = Yanıtla…
ai-menu-tone = Tonu değiştir…
ai-menu-ask = İste…
ai-menu-back = Geri
ai-action-write = Yaz
ai-action-reply = Yanıtla
ai-action-improve = İyileştir
ai-action-fix-grammar = Dil bilgisini düzelt
ai-action-shorten = Kısalt
ai-action-expand = Genişlet
ai-action-ask = İste
ai-tone-friendlier = Daha samimi
ai-tone-more-formal = Daha resmî
ai-tone-more-direct = Daha doğrudan
ai-tone-more-confident = Daha kendinden emin
ai-card-title = Yazma yardımı
ai-ask-write = Ne yazsın?
ai-ask-reply = Yanıtta ne yazsın? (isteğe bağlı)
ai-ask-ask = Ne değişsin?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Kabul et
ai-chip-decline = Kibarca reddet
ai-chip-more-time = Biraz daha zaman iste
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Bu, yazdıklarınızı ve yanıtladığınız görüşmeyi kendi koşulları altında şu sağlayıcıya gönderir: { $provider }. Bu yalnızca bir kez sorulur.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Bu, yazdıklarınızı, yanıtladığınız görüşmeyi ve nasıl yazdığınıza örnek olarak daha önce gönderdiğiniz en fazla 10 e-postayı kendi koşulları altında şu sağlayıcıya gönderir: { $provider }. Bu yalnızca bir kez sorulur.
ai-review-nothing = Önce bir şey yazın ya da değiştirilecek metni seçin.
ai-review-replace = Değiştir
ai-review-insert = Ekle
ai-review-apply-tip = İletiye koy
ai-review-stop = Durdur
ai-review-discard = At

## What went wrong (`AiError`)

ai-error-not-set-up = Yazma yardımı henüz kurulmadı: Ayarlar › Yapay Zekâ bölümünde bir sağlayıcı ve model seçin.
ai-error-bad-endpoint = Bu adres kullanılamaz. https:// kullanın; http:// yalnızca bu { -device } üzerinde kullanılabilir.
ai-error-unreachable = Yanıt veren olmadı. Model çalışıyor mu, çevrimiçi misiniz?
ai-error-unauthorized = Anahtar ya da oturum reddedildi.
ai-error-rate-limited = Sağlayıcı meşgul ya da planınızın sınırına ulaşıldı. Daha sonra yeniden deneyin.
ai-error-no-such-model = Bu model kullanılamıyor. Ayarlar › Yapay Zekâ bölümünde başka bir model seçin.
ai-error-too-long = Bu model için çok uzun.
ai-error-provider = Sağlayıcı bu sefer yanıt veremedi.
ai-error-bad-answer = Yanıt okunamadı.
ai-error-cli-missing = Program, Nimbra’nın baktığı yerde kurulu değil.
ai-error-cli-signed-out = Oturum açılmamış. Önce bir terminalde açıp oturum açın.
ai-error-tool-refused = Bir araç kullanmaya çalıştı, bu yüzden Nimbra onu durdurdu.
ai-error-cli-outdated = Bu sürüm Nimbra için çok eski. Güncelleyin, sonra yeniden deneyin.
ai-error-cli-extras = Nimbra durduramadan çalışabilecek hook’lar ya da MCP sunucuları ayarlanmış. Bunları kaldırın ya da başka bir sağlayıcı seçin.
ai-error-timed-out = Zamanında yanıt gelmedi.
ai-error-cancelled = Durduruldu.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = Yanıt { $limit } token sınırına ulaştı ve bitmeden durdu.
ai-limit-change = Sınırı değiştir
