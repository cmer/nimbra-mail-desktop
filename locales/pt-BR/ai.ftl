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
settings-ai-on-detail = Resumos, traduções e edições de um modelo que você escolhe. O Nimbra não tem servidor próprio: as solicitações vão só para onde você escolher abaixo.
settings-ai-missing-model = Escolha um modelo abaixo. Até lá, a Ajuda na escrita fica oculta nos seus e-mails.
settings-ai-missing-key = Adicione sua chave de API abaixo. Até lá, a Ajuda na escrita fica oculta nos seus e-mails.
settings-ai-missing-program = O programa não está instalado onde o Nimbra procura. Instale-o e entre, ou escolha outro provedor. Até lá, a Ajuda na escrita fica oculta nos seus e-mails.
settings-ai-missing-address = Este endereço não pode ser usado: precisa de https, ou http simples para localhost. Até ser corrigido, a Ajuda na escrita fica oculta nos seus e-mails.
settings-ai-provider = Para onde vão as solicitações
settings-ai-provider-label = Provedor
settings-ai-stays-local = Fica neste { -device }: seus e-mails não são enviados para lugar nenhum.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-sends-to = Envia os e-mails sobre os quais você pergunta para { $provider }, de acordo com os termos dele.
settings-ai-voice = Escrever como eu
settings-ai-voice-detail-local = Mostra ao modelo até 10 e-mails que você enviou, para que os textos dele pareçam seus. Eles ficam neste { -device }.
# { $provider }: a company ("Anthropic") or a service's address.
settings-ai-voice-detail = Mostra ao modelo até 10 e-mails que você enviou, para que os textos dele pareçam seus. Eles são enviados para { $provider } com o seu pedido.
settings-ai-address = Endereço
settings-ai-address-local-detail = Onde o Ollama, o LM Studio, o llama.cpp ou o Jan escuta neste { -device }.
settings-ai-address-detail = O endereço compatível com OpenAI do serviço, começando com https://.
settings-ai-address-invalid = Use um endereço https://, ou um http:// neste { -device }.
settings-ai-detecting = Procurando o Ollama e o LM Studio…
# { $runtimes }: the names of what answered, "Ollama, LM Studio".
settings-ai-detected = Em execução agora: { $runtimes }
settings-ai-detected-none = Nada está em execução nos endereços de costume.
settings-ai-install-hint = Instale o Ollama ou o LM Studio e depois baixe um modelo como qwen3.5:9b ou gemma4:12b.
settings-ai-key = Chave de API
settings-ai-key-placeholder = Cole sua chave de API
settings-ai-key-detail = Guardada no { -secrets }, nunca mostrada de novo.
settings-ai-key-optional = Só se o serviço pedir uma. Guardada no { -secrets }.
settings-ai-key-saved = Salva no { -secrets }.
settings-ai-key-save = Salvar
settings-ai-key-forget = Esquecer
settings-ai-model = Modelo
settings-ai-model-default = Padrão
settings-ai-model-detail = Os modelos que este provedor oferece a você.
settings-ai-models-loading = Carregando modelos…
settings-ai-models-unavailable = Nenhum modelo
settings-ai-models-none = Ele não oferece nenhum modelo.
settings-ai-models-none-local = Nenhum modelo ainda. Baixe um e depois clique em Atualizar.
settings-ai-models-no-runtime = Nada está em execução. Abra o Ollama ou o LM Studio e depois clique em Atualizar.
settings-ai-models-no-key = Salve sua chave de API primeiro.
settings-ai-models-refused = A chave foi recusada.
settings-ai-refresh = Atualizar
settings-ai-limit = Limite de tamanho da resposta
settings-ai-limit-detail = O máximo que um modelo pode escrever em uma resposta, em tokens, incluindo o raciocínio dele. Aumente se as respostas pararem antes de terminar.
settings-ai-cli-program = Programa
settings-ai-cli-missing = Não encontrado. Instale e faça login, depois abra isto de novo.
settings-ai-cli-model-detail = Padrão é o modelo que o Claude Code escolhe. Os outros são sempre o mais recente dele desse tipo.
settings-ai-codex-model-detail = O modelo que o Codex escolhe para você.
settings-ai-claude-code-note = Funciona pelo seu próprio Claude Code, no seu plano do Claude e de acordo com os termos da Anthropic. O Nimbra nunca lê seu login e não dá nenhuma ferramenta a ele.
settings-ai-codex-note = Funciona pelo seu próprio Codex, no seu plano do ChatGPT ou com sua chave, e de acordo com os termos da OpenAI. O Nimbra nunca lê seu login e o interrompe se ele tentar usar uma ferramenta.
settings-ai-gemini-note = Pegue uma chave no Google AI Studio, de um projeto do Cloud com faturamento ativado. No nível gratuito do Google, o que você envia pode ser usado para melhorar os produtos do Google e lido por revisores.
settings-ai-antigravity-model-detail = Os modelos que o seu Antigravity oferece. Padrão é o que ele escolhe.
settings-ai-antigravity-note = Funciona pelo seu próprio Antigravity, com sua conta do Google ou sua chave, e de acordo com os termos do Google. O Nimbra nunca lê seu login e o interrompe se ele tentar usar uma ferramenta. Precisa da versão 1.5.1 ou mais recente.
settings-ai-try = Testar
settings-ai-try-detail = Corrige uma frase curta, para verificar se ele responde.
settings-ai-try-button = Testar
settings-ai-try-running = Perguntando…
# { $answer }: the model's answer.
settings-ai-try-worked = Funciona: “{ $answer }”
settings-ai-facts = Como funciona
settings-ai-fact-server = O Nimbra não tem serviço de IA nem servidor no meio: ele fala direto com o provedor que você escolhe, com sua própria chave ou login.
settings-ai-fact-review = Nenhum modelo envia, move ou altera nada. Você vê cada resposta antes e escolhe o que manter.
settings-ai-fact-tools = Os modelos recebem o texto sobre o qual você pergunta e nada mais: nenhuma ferramenta, nenhum arquivo, nenhum outro e-mail.

## The reader's card

ai-card-summary = Resumo
# { $language }: the language's own name, "Deutsch".
ai-card-translation = Tradução · { $language }
ai-card-thinking = Pensando…
# After the model's name, on an answer written like the user's own emails ("Haiku · like 8 of your emails").
ai-card-voice = { $count ->
    [one] como { $count } dos seus e-mails
   *[other] como { $count } dos seus e-mails
}
ai-card-copy = Copiar
ai-card-again = Tentar de novo
ai-card-close = Fechar
ai-card-open-settings = Abrir Ajustes
# { $provider }: a company ("Anthropic") or a service's address.
ai-card-notice = Isto envia a conversa para { $provider }, de acordo com os termos dele. Você só verá esta pergunta uma vez.
ai-card-continue = Continuar
ai-card-cancel = Cancelar
ai-menu-summarize = Resumir
ai-menu-translate = Traduzir mensagem
ai-menu-translate-to = Traduzir para…
ai-language-search = Buscar idiomas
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
ai-menu-back = Voltar
ai-action-write = Escrever
ai-action-reply = Responder
ai-action-improve = Melhorar
ai-action-fix-grammar = Corrigir gramática
ai-action-shorten = Encurtar
ai-action-expand = Expandir
ai-action-ask = Pedir
ai-tone-friendlier = Mais simpático
ai-tone-more-formal = Mais formal
ai-tone-more-direct = Mais direto
ai-tone-more-confident = Mais confiante
ai-card-title = Ajuda na escrita
ai-ask-write = O que deve dizer?
ai-ask-reply = O que a resposta deve dizer? (opcional)
ai-ask-ask = O que deve mudar?
# Quick answers for a reply: each is also what the model is told the reply should say.
ai-chip-accept = Aceitar
ai-chip-decline = Recusar com educação
ai-chip-more-time = Pedir mais tempo
# { $provider }: a company ("Anthropic") or a service's address.
ai-review-notice = Isto envia o que você escreveu, e a conversa que você está respondendo, para { $provider }, de acordo com os termos dele. Você só verá esta pergunta uma vez.
# The same, with Settings › AI › Write like me on.
ai-review-notice-voice = Isto envia o que você escreveu, a conversa que você está respondendo e até 10 e-mails que você já enviou, como exemplos de como você escreve, para { $provider }, de acordo com os termos dele. Você só verá esta pergunta uma vez.
ai-review-nothing = Escreva algo primeiro, ou selecione o texto a mudar.
ai-review-replace = Substituir
ai-review-insert = Inserir
ai-review-apply-tip = Colocar na mensagem
ai-review-stop = Parar
ai-review-discard = Descartar

## What went wrong (`AiError`)

ai-error-not-set-up = A ajuda na escrita ainda não está configurada: escolha um provedor e um modelo em Ajustes › IA.
ai-error-bad-endpoint = Esse endereço não pode ser usado. Use https://, ou http:// só neste { -device }.
ai-error-unreachable = Nada respondeu. O modelo está em execução, e você está online?
ai-error-unauthorized = A chave ou o login foi recusado.
ai-error-rate-limited = O provedor está ocupado ou o limite do seu plano foi atingido. Tente de novo mais tarde.
ai-error-no-such-model = Esse modelo não está disponível. Escolha outro em Ajustes › IA.
ai-error-too-long = É longo demais para este modelo.
ai-error-provider = O provedor não conseguiu responder desta vez.
ai-error-bad-answer = Não foi possível ler a resposta.
ai-error-cli-missing = O programa não está instalado onde o Nimbra procura.
ai-error-cli-signed-out = Ele não está conectado. Abra-o em um terminal e faça login primeiro.
ai-error-tool-refused = Ele tentou usar uma ferramenta, então o Nimbra o interrompeu.
ai-error-cli-outdated = Esta versão é antiga demais para o Nimbra. Atualize e tente de novo.
ai-error-cli-extras = Ele tem hooks ou servidores MCP configurados, que poderiam rodar antes que o Nimbra conseguisse pará-los. Remova-os ou escolha outro provedor.
ai-error-timed-out = Sem resposta a tempo.
ai-error-cancelled = Interrompido.

## An answer stopped at the limit (Settings › AI) before it was finished

# { $limit }: the limit in tokens, its thousands grouped ("10,000"); always a round number of thousands.
ai-limit-reached = A resposta chegou ao limite de { $limit } tokens e parou antes de terminar.
ai-limit-change = Alterar limite
