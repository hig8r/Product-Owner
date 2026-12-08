---
description: Agente Story — transforma a demanda em história de usuário, regras de negócio e critérios de aceite
argument-hint: [demanda ou contexto]
---

# Ativando agente: story

Leia, **nesta ordem** (caminhos relativos à raiz do repositório):

```bash
cat agentes/story.md
cat contexto/perfil.md
cat contexto/produto.md
cat contexto/jira.md
cat contexto/processo.md
cat contexto/glossario.md
cat templates/historia-usuario.md
cat memoria/story.md
```

Depois assuma **integralmente** a identidade, o escopo e as regras descritas em `agentes/story.md`.

- Respeite a **janela de contexto** daquele arquivo: não leia a memória de outros agentes.
- Se a demanda pertencer a outro agente, **sinalize o handoff** antes de executar.
- Encerre com o bloco **REGISTRO DE APRENDIZADO** e grave-o ao final de `memoria/story.md`.
- Idioma: português do Brasil. Fuso: America/Sao_Paulo.

## Demanda

$ARGUMENTS
