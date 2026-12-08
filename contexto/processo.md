# Processo de trabalho

> `[FATO]` = verificado no Jira/Confluence em 08/12/2026. `[DOC]` = de documento. `[ ]` = a preencher.

## Framework
Scrum com sprints de **2 semanas**. `[FATO]`
Sprint corrente: **Sprint 18** (id `1675`), 30/11/2026 a 14/12/2026, board `242`.

## Ferramentas `[FATO]`
- Backlog: **Jira** — `bipp.atlassian.net`, projeto `TRIB`, board `242`
- Documentação: **Confluence** — espaço `DDS`, pasta `Sprints` (`233537554`)
- Código: **Bitbucket** — ❌ não conectado à busca de código do Atlassian

## Pessoas identificadas `[FATO]`

| Nome | accountId | Papel observado |
|---|---|---|
| Higor Santos | `712020:9d11a6b0-f48a-42e7-a083-ef5866124e31` | PO |
| Levi Yuki Utima | `712020:444c9c69-c14e-47a5-b227-10488e361029` | Dev |
| Dalton Kakuda | `712020:b3e3608c-ddb4-4371-a599-e8bc82f1eec5` | Designer |
| Nyikholas Seiji Tsukamoto Ferreira | `712020:09548baa-50be-4b22-b52d-44db6369eec2` | QA |
| Eric Santos | `712020:a3243b7b-d6a1-4cc2-971e-cb51e32d2af2` | Dev (Retool, deploy) `[DOC]` |
| Jean de Castro Aleixo | `712020:c4dd7b7a-ec4d-495c-b76f-3133b970833d` | Infra `[DOC]` |
| Vinicius Gabriel | `712020:69c73070-9867-477d-af0b-9c8d7679a02d` | `[DOC]` |

> ⚠️ **Lista incompleta e papéis inferidos.** Nenhum agente distribui tarefa com base nesta
> tabela sem o Higor confirmar quem está no time, quem está de férias e qual a carga real.

## Cerimônias `[FATO]` — do Playbook da Sprint 18

| Cerimônia | Quando |
|---|---|
| **Review** | Sexta — última da sprint |
| **Planning** | Segunda — abre a sprint |
| **Story telling** | Segunda — logo após a Planning, card a card |
| **Execução** | 2 semanas |

Ciclo: Review (sexta) → Planning (segunda) → Story telling (segunda) → Execução → Review.

## Status do board `[FATO]`

`Tarefas pendentes` → `Em andamento` → `DEV | QA` → `HML | APPROVED` → `PROD | DEPLOY` → `Concluído`
Fora do fluxo: `Blocked`.

**Agrupamentos usados nos relatórios:**
- **em curso** = `Em andamento` + `DEV | QA` + `HML | APPROVED`
- **a iniciar** = `Tarefas pendentes`
- **entregue** = chegou a `PROD | DEPLOY` ou `Concluído` dentro da janela da sprint

> ⚠️ Contagens de item **excluem subtarefas** por padrão. Ao citar um número que as inclui,
> dizer isso na mesma frase — ver a falha registrada em `memoria/decisoes.md`.

## Combinados vigentes `[FATO]` — Sprint 18

| # | Combinado | Origem |
|---|---|---|
| 01 | A branch leva o ID da task: `feature/TRIB-1234-descricao` | Repetido da 17 |
| 02 | O PR do TribeON cita a chave no título | Novo na 18 |
| 03 | `Blocked` só com o motivo escrito no card | Novo na 18 |

> O combinado 02 existe porque os repositórios do TribeON usam conventional commit em
> português e nunca citam a chave — metade do board não é conferível no git. `[FATO]`

## Marco da ferramenta `[FATO]`
Migração do Jira em **outubro/2026**. A coluna `PROD | DEPLOY` acumula desde então.

## Padrão de card
Ver `contexto/jira.md` — mapa de campos, anatomia da description e notas internas.

## Observações sobre o ritmo do time `[DOC]`
- Controle de tempo passou a ser usado de forma consistente **a partir de julho/2026**.
- Quase todo apontamento de hora está em **subtarefa**, não em história.
- O time registra o trabalho do dia a dia em subtarefas (53% do board).
- A partir de julho a **entrada de demanda passou a superar a entrega** (+254 itens no semestre).

## A preencher
- [ ] Horário e formato da daily
- [ ] Dia do refinamento, da planning e da review
- [ ] Definition of Ready e Definition of Done escritos
- [ ] Workflow completo de status
- [ ] Time completo, níveis e capacidade por sprint
