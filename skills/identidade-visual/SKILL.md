---
name: identidade-visual
description: >
  Cria a logo ou a identidade visual completa de uma empresa: 4 opções de logo em SVG,
  paleta, fontes, tom de voz, regras de uso e um guia em página HTML. Pergunta nome da empresa,
  o que ela faz, público, estilo e cores. Use quando o usuário disser "criar logo", "identidade visual",
  "marca nova", "logo para o cliente", "/genesisos:identidade-visual".
---

# /genesisos:identidade-visual — Logo e identidade visual

## Entrevista (curta)
Pergunte, em uma mensagem só: nome da empresa, o que ela faz, público, estilo desejado (ex.: moderno, clássico, divertido), cores preferidas ou a evitar, referências. Se o usuário não responder, assuma o mais razoável e diga o que assumiu.

## Escopo
- **Só a logo:** 4 opções + leia-me.md com conceito e recomendação.
- **Identidade completa:** o mesmo, mais paleta (HEX e função), 2 fontes do Google Fonts, tom de voz, regras de uso, aplicações de exemplo e `guia-identidade.html`.

## Como criar as logos (SVG)
- 4 conceitos diferentes: nome estilizado; monograma; símbolo + nome; emblema.
- Arquivos `logo-1.svg` a `logo-4.svg` em uma pasta `identidade/<nome-da-empresa>/`.
- viewBox `0 0 800 500`, fundo transparente, no máximo 3 cores, legível pequeno.
- Sem `<script>`, sem imagens externas, sem `<foreignObject>`, sem atributos de evento.
- Fontes comuns (Georgia, Arial, Trebuchet MS...) ou famílias genéricas; confira que o texto não sai cortado.

## Logo em imagem (opcional, precisa de chave)
Se existir `OPENAI_API_KEY` no `.env` e o script `scripts/gerar-imagem.js`, gere também 3 a 4 versões em imagem pela API da OpenAI e salve ao lado como `logo-img-1.png`... Sem a chave, entregue só os SVG e diga ao usuário que dá para ligar a geração por imagem (platform.openai.com → API keys).

## Regras
- Não invente dados sobre a empresa.
- Termine com resumo curto e a sua recomendação.
