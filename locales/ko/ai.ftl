# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = 이 { -device }에서
ai-provider-anthropic = Anthropic API
ai-provider-openai = OpenAI API
ai-provider-gemini = Gemini API
ai-provider-custom = 다른 서비스
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = 이 { -device }에서

## Settings › AI

settings-tab-ai = AI
settings-ai-on = 글쓰기 도우미
settings-ai-on-detail = 직접 고른 모델로 요약, 번역, 편집을 합니다. Nimbra에는 자체 서버가 없으며, 요청은 아래에서 고른 곳으로만 전송됩니다.
settings-ai-missing-model = 아래에서 모델을 선택하세요. 그전까지 메일에 글쓰기 도우미가 표시되지 않습니다.
settings-ai-missing-key = 아래에 API 키를 추가하세요. 그전까지 메일에 글쓰기 도우미가 표시되지 않습니다.
settings-ai-missing-program = Nimbra가 찾는 위치에 프로그램이 설치되어 있지 않습니다. 설치하고 로그인하거나 다른 제공업체를 선택하세요. 그전까지 메일에 글쓰기 도우미가 표시되지 않습니다.
settings-ai-missing-address = 이 주소는 사용할 수 없습니다. https 또는 localhost로 가는 일반 http여야 합니다. 고칠 때까지 메일에 글쓰기 도우미가 표시되지 않습니다.
settings-ai-provider = 요청을 보낼 곳
settings-ai-provider-label = 제공자
settings-ai-stays-local = 이 { -device }에만 머무르며, 메일은 어디에도 전송되지 않습니다.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = 질문한 메일을 { $provider }의 약관에 따라 해당 제공자에게 전송합니다.
settings-ai-voice = 나처럼 쓰기
settings-ai-voice-detail-local = 보낸 메일을 최대 10통까지 모델에 보여 주어 내가 쓴 것 같은 글을 쓰게 합니다. 메일은 이 { -device }에만 머무릅니다.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = 보낸 메일을 최대 10통까지 모델에 보여 주어 내가 쓴 것 같은 글을 쓰게 합니다. 메일은 요청과 함께 { $provider }에 전송됩니다.
settings-ai-address = 주소
settings-ai-address-local-detail = 이 { -device }에서 Ollama, LM Studio, llama.cpp 또는 Jan이 수신 대기하는 주소입니다.
settings-ai-address-detail = https://로 시작하는 서비스의 OpenAI 호환 주소입니다.
settings-ai-address-invalid = https:// 주소를 사용하거나, 이 { -device }의 주소라면 http://를 사용하십시오.
settings-ai-detecting = Ollama와 LM Studio를 찾는 중…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = 실행 중: { $runtimes }
settings-ai-detected-none = 일반적인 주소에서 실행 중인 것이 없습니다.
settings-ai-install-hint = Ollama 또는 LM Studio를 설치한 다음 qwen3.5:9b나 gemma4:12b 같은 모델을 받으십시오.
settings-ai-key = API 키
settings-ai-key-placeholder = API 키 붙여넣기
settings-ai-key-detail = { -secrets }에 보관되며 다시 표시되지 않습니다.
settings-ai-key-optional = 서비스에서 요구하는 경우에만 입력하십시오. { -secrets }에 보관됩니다.
settings-ai-key-saved = { -secrets }에 저장되었습니다.
settings-ai-key-save = 저장
settings-ai-key-forget = 삭제
settings-ai-model = 모델
settings-ai-model-default = 기본
settings-ai-model-detail = 이 제공자가 제공하는 모델입니다.
settings-ai-models-loading = 모델 불러오는 중…
settings-ai-models-unavailable = 모델 없음
settings-ai-models-none = 제공하는 모델이 없습니다.
settings-ai-models-none-local = 아직 모델이 없습니다. 모델을 받은 다음 새로고침하십시오.
settings-ai-models-no-runtime = 실행 중인 것이 없습니다. Ollama 또는 LM Studio를 시작한 다음 새로고침하십시오.
settings-ai-models-no-key = 먼저 API 키를 저장하십시오.
settings-ai-models-refused = 키가 거부되었습니다.
settings-ai-refresh = 새로고침
settings-ai-limit = 답변 길이 제한
settings-ai-limit-detail = 모델이 한 번의 답변에 쓸 수 있는 최대 분량입니다(토큰 단위, 생각 과정 포함). 답변이 끝나기 전에 멈추면 늘리세요.
settings-ai-cli-program = 프로그램
settings-ai-cli-missing = 찾을 수 없습니다. 설치하고 로그인한 다음 이 화면을 다시 여십시오.
settings-ai-cli-model-detail = 기본은 Claude Code가 고르는 모델입니다. 나머지는 항상 해당 종류의 최신 모델입니다.
settings-ai-codex-model-detail = Codex가 고르는 모델입니다.
settings-ai-claude-code-note = 사용자의 Claude Code를 통해 Claude 요금제로, Anthropic의 약관에 따라 실행됩니다. Nimbra는 로그인 정보를 읽지 않으며 어떤 도구도 제공하지 않습니다.
settings-ai-codex-note = 사용자의 Codex를 통해 ChatGPT 요금제나 키로, OpenAI의 약관에 따라 실행됩니다. Nimbra는 로그인 정보를 읽지 않으며, 도구를 사용하려 하면 중지합니다.
settings-ai-gemini-note = Google AI Studio에서 결제가 켜진 Cloud 프로젝트의 키를 받으세요. Google의 무료 등급에서는 보낸 내용이 Google 제품 개선에 쓰이고 검토자가 읽을 수 있습니다.
settings-ai-antigravity-model-detail = 사용자의 Antigravity가 제공하는 모델입니다. 기본은 Antigravity가 고르는 모델입니다.
settings-ai-antigravity-note = 사용자의 Antigravity를 통해 Google 계정이나 키로, Google의 약관에 따라 실행됩니다. Nimbra는 로그인 정보를 읽지 않으며, 도구를 사용하려 하면 중지합니다. 버전 1.5.1 이상이 필요합니다.
settings-ai-try = 테스트
settings-ai-try-detail = 짧은 문장을 고치게 해서 응답하는지 확인합니다.
settings-ai-try-button = 테스트
settings-ai-try-running = 요청 중…
# { $answer }: the model's answer.
settings-ai-try-worked = 작동합니다: “{ $answer }”
settings-ai-facts = 작동 방식
settings-ai-fact-server = Nimbra에는 AI 서비스도, 중간 서버도 없습니다. 사용자의 키나 로그인으로 선택한 제공자와 직접 통신합니다.
settings-ai-fact-review = 모델이 무언가를 보내거나 옮기거나 바꾸지 않습니다. 모든 답변을 먼저 확인하고 남길 것을 직접 고릅니다.
settings-ai-fact-tools = 모델은 질문한 텍스트만 받습니다. 도구, 파일, 다른 메일은 받지 않습니다.

## The reader's card

ai-card-summary = 요약
# { $language }: the language's own name, "Deutsch".
ai-card-translation = 번역 · { $language }
ai-card-thinking = 생각 중…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
   *[other] 내 메일 { $count }통 참고
}
ai-card-copy = 복사
ai-card-again = 다시 시도
ai-card-close = 닫기
ai-card-open-settings = 설정 열기
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = 이 대화를 { $provider }의 약관에 따라 해당 제공자에게 전송합니다. 이 질문은 한 번만 표시됩니다.
ai-card-continue = 계속
ai-card-cancel = 취소
ai-menu-summarize = 요약
ai-menu-translate = 메시지 번역
ai-menu-translate-to = 다음 언어로 번역…
ai-language-search = 언어 검색
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = “{ $language }”(으)로 번역
ai-review-go = 실행

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = 글쓰기 도우미
ai-menu-write = 쓰기…
ai-menu-reply = 답장…
ai-menu-tone = 어조 바꾸기…
ai-menu-ask = 요청…
ai-menu-back = 뒤로
ai-action-write = 쓰기
ai-action-reply = 답장
ai-action-improve = 다듬기
ai-action-fix-grammar = 문법 교정
ai-action-shorten = 줄이기
ai-action-expand = 늘리기
ai-action-ask = 요청
ai-tone-friendlier = 더 친근하게
ai-tone-more-formal = 더 격식 있게
ai-tone-more-direct = 더 직접적으로
ai-tone-more-confident = 더 자신 있게
ai-card-title = 글쓰기 도우미
ai-ask-write = 어떤 내용을 쓸까요?
ai-ask-reply = 답장에 어떤 내용을 담을까요? (선택 사항)
ai-ask-ask = 무엇을 바꿀까요?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = 수락
ai-chip-decline = 정중히 거절
ai-chip-more-time = 시간 더 요청
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = 작성한 내용과 답장하는 대화를 { $provider }의 약관에 따라 해당 제공자에게 전송합니다. 이 질문은 한 번만 표시됩니다.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = 작성한 내용, 답장하는 대화, 그리고 글쓰기 방식의 예로 이전에 보낸 메일 최대 10통을 { $provider }의 약관에 따라 해당 제공자에게 전송합니다. 이 질문은 한 번만 표시됩니다.
ai-review-nothing = 먼저 내용을 작성하거나, 바꿀 텍스트를 선택하십시오.
ai-review-replace = 바꾸기
ai-review-insert = 삽입
ai-review-apply-tip = 메시지에 넣기
ai-review-stop = 중지
ai-review-discard = 폐기

## What went wrong (`AiError`)

ai-error-not-set-up = 글쓰기 도우미가 아직 설정되지 않았습니다. 설정 › AI에서 제공자와 모델을 선택하십시오.
ai-error-bad-endpoint = 이 주소는 사용할 수 없습니다. https://를 사용하고, http://는 이 { -device }에서만 사용하십시오.
ai-error-unreachable = 응답이 없습니다. 모델이 실행 중이고 온라인 상태인지 확인하십시오.
ai-error-unauthorized = 키 또는 로그인이 거부되었습니다.
ai-error-rate-limited = 제공자가 혼잡하거나 요금제 한도에 도달했습니다. 나중에 다시 시도하십시오.
ai-error-no-such-model = 이 모델은 사용할 수 없습니다. 설정 › AI에서 다른 모델을 선택하십시오.
ai-error-too-long = 이 모델에는 너무 깁니다.
ai-error-provider = 이번에는 제공자가 응답하지 못했습니다.
ai-error-bad-answer = 답변을 읽을 수 없습니다.
ai-error-cli-missing = Nimbra가 찾는 위치에 프로그램이 설치되어 있지 않습니다.
ai-error-cli-signed-out = 로그인되어 있지 않습니다. 터미널에서 열고 먼저 로그인하십시오.
ai-error-tool-refused = 도구를 사용하려 해서 Nimbra가 중지했습니다.
ai-error-cli-outdated = 이 버전은 Nimbra에서 쓰기에 너무 오래되었습니다. 업데이트한 다음 다시 시도하세요.
ai-error-cli-extras = Nimbra가 멈추기 전에 실행될 수 있는 훅이나 MCP 서버가 설정되어 있습니다. 그것들을 제거하거나 다른 제공자를 선택하세요.
ai-error-timed-out = 제한 시간 안에 응답이 없습니다.
ai-error-cancelled = 중지되었습니다.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = 답변이 제한인 { $limit }토큰에 도달해 끝나기 전에 멈췄습니다.
ai-limit-change = 제한 변경
