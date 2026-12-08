# Jira — estrutura verificada do board TRIB

> **[FATO]** Levantado direto da API em 08/12/2026, a partir do card modelo TRIB-1593.
> Não alterar por suposição. Qualquer campo novo precisa ser verificado na API antes de entrar aqui.

## Coordenadas

| Item | Valor |
|---|---|
| Site | `bipp.atlassian.net` |
| cloudId | `a8ab090c-01a4-4cb7-9060-bb86d6b8ab2b` |
| Projeto | `TRIB` — TribeMD Portal (id `10241`) |
| Tipo de projeto | `software`, **team-managed** (`simplified: true`) |
| Board | `242` |
| Sprint corrente | Sprint 18 (id `1675`) — 30/11/2026 a 14/12/2026 |

## Tipos de issue

| Tipo | id | Hierarquia |
|---|---|---|
| Epic | `10361` | 1 |
| História | `10360` | 0 |
| Subtarefa | `10362` | -1 |

## Campos do card — mapa verificado

| Campo | id | Tipo | Exemplo em TRIB-1593 |
|---|---|---|---|
| Summary | `summary` | texto | "Como usuário do TribeMD On, quero acessar a página da Korn Ferry..." |
| Description | `description` | ADF / markdown | ver anatomia abaixo |
| Tipo de issue | `issuetype` | id | História (`10360`) |
| Epic / Pai | `parent` | chave | TRIB-948 |
| Prioridade | `priority` | id | High (`2`) |
| Responsável | `assignee` | accountId | Levi Yuki Utima |
| Relator | `reporter` | accountId | Higor Santos |
| **Designer** | `customfield_10384` | **array de usuário** | Dalton Kakuda |
| **QA** | `customfield_10386` | **array de usuário** | Nyikholas Seiji Tsukamoto Ferreira |
| **Tipo de Entrega** | `customfield_10387` | opção única | "Nova funcionalidade" (`10088`) |
| **Produto** | `customfield_10388` | opção única | "TribeON" (`10090`) |
| Sprint | `customfield_10020` | array | Sprint 18 (`1675`) |
| Story point estimate | `customfield_10016` | número | `null` no modelo |
| Labels | `labels` | array | design, feature, frontend, high, tribeon |

> ⚠️ `Designer` e `QA` são **arrays de usuário**, não campo simples. O payload é `[{"accountId": "..."}]`.

## Prioridades

| Nome | id |
|---|---|
| Highest | `1` |
| High | `2` |
| Medium | `3` |

## Anatomia da description (padrão TRIB-1593)

```markdown
### Contexto
Problema, origem da demanda, por que agora. Parágrafos corridos, não bullets.

### O que esperamos
Comportamento esperado em prosa. Resultado, não implementação.

### Criterios de aceite
* Afirmações verificáveis, uma por linha.

### Dependências
O que trava, e o que NÃO se confunde com esta história (links para cards próximos).
```

Observações sobre o estilo real do board:
- O **summary já é a história** no formato "Como [usuário], quero [ação] para [benefício]".
- Os critérios de aceite do board **não** usam Dado/Quando/Então — usam afirmações diretas.
- A description não repete a história; ela contextualiza.
- "O que esperamos" é escrito em prosa, em linguagem de produto, sem jargão técnico.

## Notas internas (comentários restritos)

TRIB-1593 tem **dois comentários** com `visibility: {type: "role", value: "Administrator"}`:

1. **NOTA INTERNA — contexto da task**, com checklist: problema/origem · por que agora · decisões já tomadas · o que NÃO entra no escopo · riscos e dependências · como validar. Seguido de "Dados da criação" (tipo, prioridade, epic, responsável, autor, data).
2. **NOTA INTERNA** em prosa: resumo da decisão de produto e por que entrou como História própria e não como subtarefa de outro card.

> Esse é o lugar onde mora o raciocínio de produto que não deve poluir o card visível ao time.

## Subtarefas

Nomeadas por disciplina, prefixadas: `Design: <titulo>`, `Frontend: <titulo>`.
O campo **Designer só é preenchido quando existe subtarefa de Design**.

## Status observados

`Tarefas pendentes` · `Em andamento` · `PROD | DEPLOY`

> Lista incompleta — levantar o workflow completo antes de qualquer automação que faça transição de status.

## Pessoas identificadas

| Nome | accountId | Papel observado |
|---|---|---|
| Higor Santos | `712020:9d11a6b0-f48a-42e7-a083-ef5866124e31` | PO / relator |
| Levi Yuki Utima | `712020:444c9c69-c14e-47a5-b227-10488e361029` | Responsável (dev) |
| Dalton Kakuda | `712020:b3e3608c-ddb4-4371-a599-e8bc82f1eec5` | Designer |
| Nyikholas Seiji Tsukamoto Ferreira | `712020:09548baa-50be-4b22-b52d-44db6369eec2` | QA |

> Lista parcial — levantar o time completo e os papéis antes de automatizar distribuição de tarefas.

## Acessos — estado verificado em 08/12/2026

| Recurso | Status |
|---|---|
| Jira (ler, criar, editar, comentar, transicionar) | ✅ conectado como Higor Santos |
| Confluence | ✅ disponível |
| **Código no Bitbucket** | ❌ `PERMISSION_DENIED — Requested cloud has no accessible search resources` |

> A busca de código do Atlassian existe (`searchCode`, `getCodeFile`, `scanCodeRepo`), mas **nenhum repositório está conectado** a este site. Enquanto isso não mudar, o agente Tech Lead **não tem contexto de código** e deve declarar isso em toda análise.
