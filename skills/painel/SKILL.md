---
name: painel
description: >
  Abre o painel do Genesis OS no navegador (pesquisa de empresa, prospecção, clientes, sites, anúncios e Estúdio),
  já ligado à pasta do negócio em que a sessão está. Use quando o usuário disser "abrir o painel",
  "abre o painel", "/genesisos:painel" ou pedir a tela visual do Genesis OS.
allowed-tools: Bash(node:*)
---

# /genesisos:painel — Abrir o painel

## O que fazer
1. Rode, na pasta atual (a pasta do negócio do usuário):

```bash
node "${CLAUDE_PLUGIN_ROOT}/painel-local/server.js" --fundo
```

O comando sobe o painel em segundo plano e abre o navegador em `http://localhost:4747`. Se o painel já estava aberto, só abre a aba de novo.

2. Responda em uma ou duas frases: o painel abriu em `localhost:4747`, os arquivos que ele criar caem na pasta do negócio, e ele continua aberto mesmo com esta conversa fechada.

## Se der erro
- `node` não encontrado: o Node.js não está instalado. Diga para baixar a versão LTS em nodejs.org, instalar, fechar e abrir o Claude Code de novo.
- Porta 4747 ocupada por outro programa: rode com `PAINEL_PORTA=4748` na frente do comando (no Windows, use `set PAINEL_PORTA=4748&& node ...`) e avise o endereço novo.

## Para fechar o painel
```bash
node "${CLAUDE_PLUGIN_ROOT}/painel-local/server.js" --parar
```

## Avisos
- Não explique o código do painel nem rode outras coisas: a tarefa é só abrir.
- O painel só é acessível neste computador.
- As partes do painel que usam o Claude (pesquisa de empresa, sites, logos, anúncios, Estúdio) consomem o uso do plano Claude do usuário. Busca no Google Maps, lista de leads, clientes e metas não consomem.
