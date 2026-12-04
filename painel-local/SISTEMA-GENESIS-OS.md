# Sistema Genesis OS: instalar o plugin e abrir o painel

Faça uma vez só, na ordem. Leva uns 10 minutos.

## 1. Instalar os programas
1. **Node.js** (versão LTS): nodejs.org
2. **Git**: git-scm.com
3. **Google Chrome**
4. **Claude Code**, instalado e logado na sua conta Claude

## 2. Criar a pasta do seu negócio
Crie uma pasta nova, por exemplo `Documentos/Meu Negocio`. É nela que o Genesis OS guarda tudo: memória, clientes, sites e logos.

## 3. Abrir o Claude Code nessa pasta
1. Abra a pasta `Meu Negocio` no Explorador de Arquivos.
2. Clique na barra de endereço lá em cima, apague o texto, digite `cmd` e aperte **Enter**. Abre uma janela preta já dentro da pasta.
3. Digite `claude` e aperte Enter.

## 4. Instalar o plugin (uma vez só)
No Claude Code, digite:

`/plugin install genesisos --marketplace oleonardoferri/GenesisOS`

Se ele perguntar se pode adicionar o marketplace, responda `y`. Depois feche o Claude Code e abra de novo (passo 3).

## 5. Ligar o sistema e abrir o painel
No Claude Code, digite:
1. `/genesisos:instalar` e responda as perguntas (acontece uma vez).
2. `/genesisos:painel` para abrir o painel no navegador, em `localhost:4747`.

Nos outros dias: abra o Claude Code na pasta do negócio (passo 3) e digite `/genesisos:painel`.

## Se algo falhar
- "node não é reconhecido": instale o Node.js, feche a janela preta e abra de novo.
- Windows bloqueou um arquivo: não clique em arquivos `.cmd`. Use sempre o comando `/genesisos:painel`.
- Para atualizar o plugin quando sair versão nova: `/plugin` e atualize o Genesis OS.
