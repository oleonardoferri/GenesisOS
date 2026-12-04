# Painel Genesis OS (local)

Painel que roda no seu computador e abre no navegador. Faz tudo por ele:
- **Prospecção**: busca empresas no Google Maps, filtra e monta a lista de leads, com WhatsApp de um clique.
- **Pesquisar empresa**: o Claude pesquisa mercado, concorrência e presença digital.
- **Sites**: o Claude cria o site do cliente e você abre para revisar.
- **Clientes**: quadro por fase e receita mensal.

## Antes de usar (uma vez só)
1. Node.js: https://nodejs.org (versão LTS)
2. Git: https://git-scm.com (para instalar o buscador)
3. Google Chrome
4. Claude Code instalado e logado (para pesquisar e criar sites)

## Jeito mais fácil: pelo Claude Code
Com o plugin Genesis OS instalado, abra o Claude Code na pasta do negócio e digite `/genesisos:painel`. Veja `SISTEMA-GENESIS-OS.md`.

## Como abrir (alternativa)
- **Mac**: dê dois cliques em `Abrir Painel.command` (se o Mac bloquear: clique com o botão direito > Abrir).
- **Windows**: dê dois cliques em `Abrir Painel.cmd`.

O painel abre sozinho em http://localhost:4747. Deixe a janela preta aberta enquanto usa.
Seus dados ficam na pasta `genesisos-painel`, dentro da sua pasta de usuário.

## Observações
- Na primeira busca o buscador é instalado sozinho (leva alguns minutos).
- Só o seu computador acessa o painel; ele não fica aberto na internet.
- Use a busca com moderação: o Google pode bloquear temporariamente quem busca demais.
