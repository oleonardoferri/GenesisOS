# Genesis OS: o sistema operacional do seu negócio no Claude Code

> Plugin do Claude Code, em português. Memória da sua empresa, identidade
> visual e 19 skills de marketing, SEO, Google Ads e prospecção de clientes.
> Você dirige, o Claude trabalha.

Você instala uma vez. Depois, em qualquer pasta que seja o seu negócio, o
Claude já começa a conversa sabendo quem você é, como você fala e o que
importa essa semana. Pede um carrossel, ele sai na sua identidade. Pede
leads, ele busca no Google Maps e monta o site de prévia. Pede o relatório
dos anúncios, ele lê o CSV e te mostra onde o dinheiro tá vazando.

Bora voar.

---

## O que é o Genesis OS

O Claude Code é a ferramenta da Anthropic que roda o Claude dentro do seu
computador, numa pasta sua. O Genesis OS é um plugin pra ele: um pacote de
skills (roteiros que o Claude segue) mais um mod (um pedaço de código que
muda o próprio Claude Code enquanto você trabalha).

Juntos, eles transformam o Claude num agente de IA que conhece o seu
negócio. Na prática:

**Ele lembra.** Três arquivos de texto em `_memoria/` guardam quem é a
empresa, o tom de voz e o foco atual. Toda sessão começa com eles no
contexto. Quando você corrige algo ("não escreve assim", "esse cliente
saiu"), o Claude pergunta se quer salvar, e salva no lugar certo.

**Ele tem a sua cara.** `identidade/design-guide.md` guarda cores, fontes e
logo. Carrossel, proposta, slide: tudo sai com a marca.

**Ele faz o trabalho repetitivo.** 19 skills prontas, e um jeito de criar as
suas: você conta o que repete toda semana e o Claude transforma em skill.

Não precisa saber programar. Precisa saber responder perguntas sobre o seu
negócio.

---

## Como instalar o Genesis OS no Claude Code

Abre o Claude Code em qualquer pasta e cola:

```
/plugin install genesisos --marketplace oleonardoferri/GenesisOS
```

Ele pergunta se pode adicionar o marketplace (`y`) e em qual escopo.
Escolhe `user`, que vale pra todas as suas pastas. Depois aparecem três
opções (painel, linha de status, freio no git). Pode deixar tudo ligado;
dá pra mudar no `/config` quando quiser.

Prefere o terminal? Dá no mesmo:

```bash
claude plugin install genesisos --marketplace oleonardoferri/GenesisOS
```

No app do Claude pra desktop, onde o `/plugin` não existe: clica no `+`
do lado da caixa de texto, depois Plugins, Add marketplace com
`oleonardoferri/GenesisOS`, e Add plugin.

Ainda não tem o Claude Code? É da Anthropic, instala pelo site
([code.claude.com](https://code.claude.com)), funciona no Mac, Windows e
Linux, e precisa de um plano pago do Claude (Pro, Max, Team) ou de uma
chave da API.

---

## Ligando o sistema na sua empresa

Cria uma pasta com o nome do seu negócio (ou usa uma que já existe), abre
o Claude Code nela e roda:

```
/genesisos:instalar
```

Ele monta a estrutura (`_memoria/`, `identidade/`, `marketing/`,
`saidas/`, `dados/`, `scripts/`) e faz uma entrevista de uns cinco
minutos: o que você vende, pra quem, como você escreve, qual o gargalo de
hoje, quais as cores da marca. Você só responde. No fim, a memória tá
preenchida e o sistema te conhece.

Roda uma vez só. Depois é abrir o Claude na pasta e pedir as coisas.

---

## O que muda no Claude Code com o Genesis OS

Essa é a parte do mod. Dentro de uma pasta do Genesis OS:

- **A memória entra sozinha.** Empresa, preferências e estratégia vão pro
  contexto como instruções do projeto, do lado do `CLAUDE.md`. Mudou o
  arquivo, o Claude recebe a versão nova. Ninguém precisa pedir pra ler.
- **As regras vêm junto.** Ler a memória antes de responder, perguntar
  antes de salvar uma correção, avisar quando o contexto mudou, sugerir
  skill pra tarefa que se repete. Tudo isso entra em toda sessão, direto
  do plugin, sem depender de um arquivo que você pode apagar sem querer.
- **Painel do lado do chat.** Mostra o negócio, o foco, o tom, quais
  arquivos de memória estão preenchidos e quando foram atualizados, e
  botões de atalho: abrir sessão, atualizar memória, salvar no GitHub.
  Abre sozinho em terminal largo. `/genesisos` abre a qualquer hora.
- **Linha de status.** `Genesis OS · Acme · foco: fechar 3 clientes` fica
  embaixo do prompt, pra você não perder o fio.
- **Aviso quando a memória muda.** O Claude editou `estrategia.md`? O
  painel e o status atualizam na hora, e aparece um aviso.
- **Freio no git.** `git push --force`, `git reset --hard` e parentes só
  rodam depois que você confirma. Se não tiver como perguntar, não roda.

Fora de uma pasta do Genesis OS, o plugin fica quieto. Só avisa uma vez, por
pasta, que o `/genesisos:instalar` existe.

---

## Genesis OS no VS Code e no Antigravity

O mesmo sistema também existe como extensão de editor, na pasta [vscode/](vscode/). Ela lê a
mesma memória, traz as mesmas 19 skills e deixa você escolher quem roda o trabalho: Claude Code
(sua conta Claude), Codex (sua conta ChatGPT) ou Antigravity (sua conta Google). Cada um entra
pelo login oficial do próprio CLI, e a extensão só monta o pedido e mostra o que está acontecendo
num console ao lado do editor. Funciona no VS Code, no Antigravity IDE e no Cursor.

Enquanto ela não está no marketplace, instala pelo arquivo `.vsix` gerado em `vscode/`:

```
cd vscode && npm install && npm run empacotar
code --install-extension genesisos-0.1.0.vsix
```

O resto está no [README da extensão](vscode/README.md).

## As skills

São 19 skills do Claude Code, prontas pra usar. Digita `/genesisos:` e a
lista aparece.

### Pra tocar o dia a dia

- `/genesisos:abrir` resume o contexto em cinco linhas e pergunta o que vamos fazer.
- `/genesisos:salvar` faz commit e push no GitHub, até pra quem nunca usou git.
- `/genesisos:atualizar` compara a memória com o que tá na pasta e propõe o que atualizar.
- `/genesisos:novo-projeto` cria uma pasta isolada pra cada cliente ou iniciativa, com contexto próprio.
- `/genesisos:mapear-rotinas` pergunta o que você repete toda semana e cria uma skill pra cada coisa.
- `/genesisos:criacao-canonica-de-skills` cria, refatora e audita skills com um método mais profundo.

### Conteúdo e SEO

- `/genesisos:carrossel` cria carrossel pro Instagram (1080×1350) na identidade da marca, com ou sem foto gerada por IA, e já deixa a legenda pronta.
- `/genesisos:publicar-tema` pega um tema e entrega artigo de blog, carrossel e três legendas (Instagram, Facebook, LinkedIn), tudo amarrado.
- `/genesisos:seo` roda o fluxo de SEO em 8 passos: demanda, concorrência, Google Meu Negócio, on-page, conteúdo, Google Ads, monitoramento e GEO (aparecer no ChatGPT, Gemini e Perplexity).
- `/genesisos:responder-avaliacoes` escreve respostas humanas pras avaliações do Google.
- `/genesisos:aprovar-post` publica blog, Instagram e Facebook num comando só.

### Google Ads e Meta Ads

- `/genesisos:anuncio-google` monta a campanha inteira num CSV pronto pra importar no Google Ads Editor.
- `/genesisos:relatorio-ads` lê os exports do Google Ads e do Meta Ads e devolve o relatório da semana, com alertas e o que fazer.
- `/genesisos:ads` pesquisa na Biblioteca de Anúncios da Meta o que os concorrentes anunciam agora e sugere textos, imagens e para onde mover a verba. Só sugere: não altera a sua conta. Skill original da Alavancax (alavancax.com), de uso livre.

### Prospecção de clientes

- `/genesisos:prospecta-maps` parte de um nicho e uma cidade, busca as empresas no Google Maps, confere o CNPJ na Receita, monta um site de prévia pra cada lead e deixa a primeira mensagem e os follow-ups prontos. A proposta em PDF sai quando você pedir. Sem chave de API.

### Produção

- `/genesisos:analisar-dados` lê CSV, planilha ou PDF e devolve um resumo executivo.
- `/genesisos:email-profissional` rascunha um email a partir do que você contar.

As skills que você criar pro seu negócio ficam em `.claude/skills/` da sua
pasta, fora do plugin, e você chama como `/<nome>`.

---

## Perguntas que sempre aparecem

**O Genesis OS é grátis?** O plugin é aberto e gratuito. O que você paga é o
Claude Code: plano Pro, Max ou Team do Claude, ou a API da Anthropic.

**Precisa saber programar?** Não. Você conversa em português e responde
perguntas sobre o seu negócio. Os comandos são uma barra e um nome.

**Funciona no Windows?** Sim. Mac, Windows e Linux, no terminal, no VS
Code ou no app do Claude.

**Onde ficam os meus dados?** Na sua pasta, no seu computador. Memória,
identidade e tudo que o sistema gera são arquivos de texto seus, que você
pode abrir, editar e versionar no GitHub. O plugin é só leitura e se
atualiza pelo `/plugin`.

**O que é um plugin do Claude Code?** Um pacote que adiciona skills,
comandos e comportamento ao Claude Code, instalado com uma linha. O Genesis OS
é um deles.

**Dá pra ver o que o plugin faz no meu Claude?** Dá, é tudo código aberto
aqui. `hooks/sistema.ts` tem as regras que entram no contexto;
`hooks/register.tsx` tem o mod.

**Eu usava o Genesis OS clonando este repositório. E agora?** Instala o plugin
e, na pasta do negócio: apaga `.claude/skills/` (as skills vêm do plugin;
as que você criou podem ficar), tira do `CLAUDE.md` as regras gerais do
Genesis OS (o plugin já injeta todas) e troca `/abrir` por `/genesisos:abrir` no
hábito. Memória, identidade e saídas ficam como estão.

---

## A tese

IA não é uma ferramenta que a sua empresa usa. É o sistema operacional em
que ela roda.

A diferença não é velocidade. É capacidade nova: uma pessoa com IA constrói
o que antes exigia um time inteiro. Cada processo que hoje roda em malha
aberta (decide, executa, não mede, repete cego) vira malha fechada dentro
do Genesis OS (decide, executa, captura, realimenta, ajusta sozinho).

O sistema não substitui você. Vira parte da sua empresa.

---

## Pra quem quer mexer no código

Este repositório é o plugin e o marketplace ao mesmo tempo.

```
.claude-plugin/   plugin.json e marketplace.json
hooks/            register.tsx (o mod), memoria.ts (lê o workspace), sistema.ts (as regras)
types/            contrato do estado do mod
tests/            testes do mod
skills/           as 19 skills
templates/        perfis de CLAUDE.md, catálogos e o esqueleto do workspace
```

```bash
claude plugin validate .     # manifesto, marketplace e hooks
claude plugin test .         # testes do mod
claude --plugin-dir .        # numa pasta de negócio, carrega este checkout
```

---

Genesis OS
