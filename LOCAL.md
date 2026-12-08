# Rodar o time de produto na sua maquina

Este repositorio nasceu numa sessao em nuvem. Na nuvem, o agente **nao consegue ler
o codigo do Bitbucket** — ver `memoria/decisoes.md`, D-007. Rodando local, ele le,
usando a sua propria chave SSH. Nenhuma credencial e compartilhada com ninguem.

## Instalacao (uma vez so)

```bash
mkdir -p ~/Desenvolvimento && cd ~/Desenvolvimento
git clone git@bitbucket.org:bippassistant/tribe-md-backend.git
git clone https://github.com/hig8r/Product-Owner.git
cd Product-Owner && bash instalar-local.sh
```

O `instalar-local.sh` copia os 12 comandos para `~/.claude/commands/` ja com o
caminho absoluto desta pasta embutido. Resultado: `/po`, `/story`, `/techlead` e os
demais funcionam **de qualquer pasta**, inclusive de dentro do repositorio do backend.

## Uso no dia a dia

```bash
cd ~/Desenvolvimento/tribe-md-backend
claude
```

Dali, `/techlead` le o codigo real **e** o contexto de produto ao mesmo tempo.
E a unica configuracao em que ele cumpre o papel completo que foi desenhado para ele.

Para trabalho que nao toca codigo (`/planning`, `/review`, `/project`), rodar de dentro
da pasta `Product-Owner` tambem funciona — ali valem os comandos do proprio repositorio.

## Sincronizar o aprendizado

Os agentes escrevem em `memoria/`. Isso e o acumulo do time de produto — nao deixe so
na maquina:

```bash
cd ~/Desenvolvimento/Product-Owner
git add -A && git commit -m "memoria: <o que foi aprendido>" && git push
```

## Depois de atualizar o repositorio

Se os comandos em `.claude/commands/` mudarem, rode o instalador de novo:

```bash
cd ~/Desenvolvimento/Product-Owner && git pull && bash instalar-local.sh
```

## O que fica para tras ao sair da nuvem

- A sessao agendada de quarta 10h30 (`/project` buscando novidades) continua rodando
  na nuvem, **sem acesso ao Jira** — a organizacao nao permite conectores em tarefas
  agendadas. Local, `/project` tem Jira quando voce roda na mao.
- Os conectores Atlassian (Jira e Confluence) dependem de estarem conectados tambem
  no Claude Code da sua maquina. Verifique com `/mcp` na primeira execucao local.
