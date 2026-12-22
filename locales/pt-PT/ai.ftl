# Writing help: the user's own model (on this computer, their API key, or their installed
# Claude Code or Codex) summarizing, translating and editing mail. Settings › AI, the
# reader's card, and what went wrong.

## Where requests go

ai-provider-local = Neste { -device }
ai-provider-anthropic = API da Anthropic
ai-provider-openai = API da OpenAI
ai-provider-gemini = API do Gemini
ai-provider-custom = Outro serviço
ai-provider-claude-code = Claude Code
ai-provider-codex = Codex
ai-provider-antigravity = Antigravity
# The card's line naming where it ran, before the model: "On this Mac · qwen3.5:9b".
ai-source-local = Neste { -device }

## Settings › AI

settings-tab-ai = IA
settings-ai-on = Ajuda na escrita
settings-ai-on-detail = Resumos, traduções e edições de um modelo à sua escolha. O Nimbra não tem servidor próprio: os pedidos vão apenas para onde escolher abaixo.
settings-ai-missing-model = Escolha um modelo abaixo. Até lá, a Ajuda na escrita fica oculta no seu correio.
settings-ai-missing-key = Adicione a sua chave de API abaixo. Até lá, a Ajuda na escrita fica oculta no seu correio.
settings-ai-missing-program = O programa não está instalado onde o Nimbra procura. Instale-o e inicie sessão, ou escolha outro fornecedor. Até lá, a Ajuda na escrita fica oculta no seu correio.
settings-ai-missing-address = Este endereço não pode ser usado: precisa de https, ou http simples para localhost. Até ser corrigido, a Ajuda na escrita fica oculta no seu correio.
settings-ai-provider = Para onde vão os pedidos
settings-ai-provider-label = Fornecedor
settings-ai-stays-local = Fica neste { -device }: o seu e-mail não é enviado para lado nenhum.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Envia o e-mail sobre o qual pergunta para { $provider }, segundo os respetivos termos.
settings-ai-voice = Escrever como eu
settings-ai-voice-detail-local = Mostra ao modelo até 10 e-mails que enviou, para que os textos dele pareçam seus. Ficam neste { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Mostra ao modelo até 10 e-mails que enviou, para que os textos dele pareçam seus. São enviados para { $provider } com o seu pedido.
settings-ai-address = Endereço
settings-ai-address-local-detail = Onde o Ollama, o LM Studio, o llama.cpp ou o Jan escuta neste { -device }.
settings-ai-address-detail = O endereço compatível com OpenAI do serviço, a começar por https://.
settings-ai-address-invalid = Use um endereço https://, ou um http:// neste { -device }.
settings-ai-detecting = A procurar o Ollama e o LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Em execução: { $runtimes }
settings-ai-detected-none = Nada está em execução nos endereços habituais.
settings-ai-install-hint = Instale o Ollama ou o LM Studio e depois transfira um modelo como qwen3.5:9b ou gemma4:12b.
settings-ai-key = Chave de API
settings-ai-key-placeholder = Cole a sua chave de API
settings-ai-key-detail = Guardada no { -secrets }, nunca mais é mostrada.
settings-ai-key-optional = Só se o serviço pedir uma. Guardada no { -secrets }.
settings-ai-key-saved = Guardada no { -secrets }.
settings-ai-key-save = Guardar
settings-ai-key-forget = Esquecer
settings-ai-model = Modelo
settings-ai-model-default = Predefinido
settings-ai-model-detail = Os modelos que este fornecedor lhe oferece.
settings-ai-models-loading = A carregar modelos…
settings-ai-models-unavailable = Nenhum modelo
settings-ai-models-none = Não oferece nenhum modelo.
settings-ai-models-none-local = Ainda não há modelos. Transfira um e depois clique em Atualizar.
settings-ai-models-no-runtime = Nada está em execução. Abra o Ollama ou o LM Studio e depois clique em Atualizar.
settings-ai-models-no-key = Guarde primeiro a sua chave de API.
settings-ai-models-refused = A chave foi recusada.
settings-ai-refresh = Atualizar
settings-ai-limit = Limite de tamanho da resposta
settings-ai-limit-detail = O máximo que um modelo pode escrever numa resposta, em tokens, incluindo o seu raciocínio. Aumente-o se as respostas pararem antes de terminar.
settings-ai-cli-program = Programa
settings-ai-cli-missing = Não encontrado. Instale-o e inicie sessão, depois volte a abrir isto.
settings-ai-cli-model-detail = Predefinido é o modelo que o Claude Code escolhe. Os outros são sempre o mais recente desse tipo.
settings-ai-codex-model-detail = O modelo que o Codex escolhe por si.
settings-ai-claude-code-note = Funciona através do seu próprio Claude Code, no seu plano Claude e segundo os termos da Anthropic. O Nimbra nunca lê o seu início de sessão e não lhe dá ferramentas.
settings-ai-codex-note = Funciona através do seu próprio Codex, no seu plano ChatGPT ou com a sua chave, e segundo os termos da OpenAI. O Nimbra nunca lê o seu início de sessão e interrompe-o se tentar usar uma ferramenta.
settings-ai-gemini-note = Obtenha uma chave no Google AI Studio, de um projeto do Cloud com a faturação ativada. No nível gratuito da Google, o que envia pode ser usado para melhorar os produtos da Google e lido por revisores.
settings-ai-antigravity-model-detail = Os modelos que o seu Antigravity oferece. Predefinido é o que ele escolhe.
settings-ai-antigravity-note = Funciona através do seu próprio Antigravity, com a sua conta Google ou a sua chave, e segundo os termos da Google. O Nimbra nunca lê o seu início de sessão e interrompe-o se tentar usar uma ferramenta. Requer a versão 1.5.1 ou mais recente.
settings-ai-try = Experimentar
settings-ai-try-detail = Corrige uma frase curta, para confirmar que responde.
settings-ai-try-button = Experimentar
settings-ai-try-running = A perguntar…
# { $answer }: the model's answer.
settings-ai-try-worked = Funciona: “{ $answer }”
settings-ai-facts = Como funciona
settings-ai-fact-server = O Nimbra não tem serviço de IA nem servidor intermédio: fala diretamente com o fornecedor que escolher, com a sua própria chave ou início de sessão.
settings-ai-fact-review = Nenhum modelo envia, move ou altera nada. Vê cada resposta primeiro e escolhe o que manter.
settings-ai-fact-tools = Os modelos recebem o texto sobre o qual pergunta e mais nada: nenhuma ferramenta, nenhum ficheiro, nenhum outro e-mail.

## The reader's card

ai-card-summary = Resumo
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Tradução · { $language }
ai-card-thinking = A pensar…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] como { $count } dos seus e-mails
   *[other] como { $count } dos seus e-mails
}
ai-card-copy = Copiar
ai-card-again = Tentar novamente
ai-card-close = Fechar
ai-card-open-settings = Abrir Definições
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Isto envia a conversa para { $provider }, segundo os respetivos termos. Esta pergunta só é feita uma vez.
ai-card-continue = Continuar
ai-card-cancel = Cancelar
ai-menu-summarize = Resumir
ai-menu-translate = Traduzir mensagem
ai-menu-translate-to = Traduzir para…
ai-language-search = Pesquisar idiomas
# The last row of the list of languages while the search names none of them:
# { $language } is what was typed, used as the language.
ai-menu-translate-typed = Traduzir para “{ $language }”
ai-review-go = Gerar

## The composer's writing help: ⌘J's menu and the card above the message

ai-compose-tip = Ajuda na escrita
ai-menu-write = Escrever…
ai-menu-reply = Responder…
ai-menu-tone = Mudar o tom…
ai-menu-ask = Pedir…
ai-menu-back = Retroceder
ai-action-write = Escrever
ai-action-reply = Responder
ai-action-improve = Melhorar
ai-action-fix-grammar = Corrigir gramática
ai-action-shorten = Encurtar
ai-action-expand = Desenvolver
ai-action-ask = Pedir
ai-tone-friendlier = Mais simpático
ai-tone-more-formal = Mais formal
ai-tone-more-direct = Mais direto
ai-tone-more-confident = Mais confiante
ai-card-title = Ajuda na escrita
ai-ask-write = O que deve dizer?
ai-ask-reply = O que deve dizer a resposta? (opcional)
ai-ask-ask = O que deve mudar?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Aceitar
ai-chip-decline = Recusar com delicadeza
ai-chip-more-time = Pedir mais tempo
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Isto envia o que escreveu, e a conversa a que responde, para { $provider }, segundo os respetivos termos. Esta pergunta só é feita uma vez.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Isto envia o que escreveu, a conversa a que responde e até 10 e-mails que já enviou, como exemplos de como escreve, para { $provider }, segundo os respetivos termos. Esta pergunta só é feita uma vez.
ai-review-nothing = Escreva algo primeiro, ou selecione o texto a alterar.
ai-review-replace = Substituir
ai-review-insert = Inserir
ai-review-apply-tip = Colocar na mensagem
ai-review-stop = Parar
ai-review-discard = Descartar

## What went wrong (`AiError`)

ai-error-not-set-up = A ajuda na escrita ainda não está configurada: escolha um fornecedor e um modelo em Definições › IA.
ai-error-bad-endpoint = Esse endereço não pode ser usado. Use https://, ou http:// apenas neste { -device }.
ai-error-unreachable = Nada respondeu. O modelo está em execução, e tem ligação à internet?
ai-error-unauthorized = A chave ou o início de sessão foi recusado.
ai-error-rate-limited = O fornecedor está ocupado ou atingiu o limite do seu plano. Tente novamente mais tarde.
ai-error-no-such-model = Esse modelo não está disponível. Escolha outro em Definições › IA.
ai-error-too-long = É demasiado longo para este modelo.
ai-error-provider = O fornecedor não conseguiu responder desta vez.
ai-error-bad-answer = Não foi possível ler a resposta.
ai-error-cli-missing = O programa não está instalado onde o Nimbra procura.
ai-error-cli-signed-out = Não tem sessão iniciada. Abra-o num terminal e inicie sessão primeiro.
ai-error-tool-refused = Tentou usar uma ferramenta, por isso o Nimbra interrompeu-o.
ai-error-cli-outdated = Esta versão é demasiado antiga para o Nimbra. Atualize-a e tente novamente.
ai-error-cli-extras = Tem hooks ou servidores MCP configurados, que poderiam ser executados antes de o Nimbra os conseguir parar. Remova-os ou escolha outro fornecedor.
ai-error-timed-out = Sem resposta a tempo.
ai-error-cancelled = Interrompido.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = A resposta atingiu o limite de { $limit } tokens e parou antes de terminar.
ai-limit-change = Alterar limite
