# Registro de decisões

| ID | Data | Tipo | Decisão | Status |
|---|---|---|---|---|
| D-001 | 2026-12-08 | Compartilhada | Criação no Jira só após aprovação em lote | Vigente |
| D-002 | 2026-12-08 | Produto | Relatórios no Confluence, pasta Sprints, não na aba Relatórios | Vigente |
| D-003 | 2026-12-08 | Produto | Registro retroativo fora da sprint e fora das métricas | Vigente |
| D-004 | 2026-12-08 | Técnica | Tech Lead opera em modo conceitual até o Bitbucket ser conectado | Vigente |
| D-005 | 2026-12-08 | Produto | Toda contagem declara se inclui subtarefa | Vigente |

---

### D-001 — Criação no Jira só após aprovação em lote
- **Contexto:** o sistema foi pedido para operar "sem tanta interferência humana", mas criar
  card é ação externa, visível ao time e difícil de reverter. Transcrição de daily é fonte ruidosa.
- **Alternativas:** criar direto sem marca · criar direto com label · rascunho + aprovação.
- **Decisão:** rascunho + aprovação em lote, com label `agente-gerado`.
- **Consequências:** um ponto humano obrigatório por rodada, em troca de auditabilidade.
- **Como revisitar:** depois de ~5 sprints, se a taxa de correção na aprovação for baixa.
- **Status:** Vigente

### D-002 — Relatórios no Confluence
- **Contexto:** pedido original era criar relatório na aba Relatórios do Jira. Essa aba é fechada:
  burndown, burnup, velocity e fluxo cumulativo são gerados pelo Jira. Não há API nem interface
  para relatório customizado ali.
- **Decisão:** publicar no Confluence, espaço `DDS`, pasta **Sprints** (`233537554`), no formato
  do Playbook de sprint.
- **Status:** Vigente

### D-003 — Registro retroativo fora das métricas
- **Contexto:** o pedido era que o Story criasse e concluísse card para trabalho já feito sem
  registro. Isso entraria como entrega da sprint corrente e corromperia velocity e burndown —
  justamente os números que Planning e Review produzem.
- **Decisão:** label `registro-retroativo`, sem sprint, excluído de toda métrica de entrega.
- **Status:** Vigente

### D-004 — Tech Lead em modo conceitual
- **Contexto:** `searchCode` retornou `PERMISSION_DENIED — Requested cloud has no accessible
  search resources` em 08/12/2026. Nenhum repositório conectado ao `bipp.atlassian.net`.
- **Risco aceito:** o Tech Lead valida clareza e didática, **não** viabilidade real.
- **Como revisitar:** quando um admin conectar o Bitbucket à busca de código do Atlassian.
- **Status:** Vigente

### D-005 — Toda contagem declara se inclui subtarefa
- **Contexto:** o Playbook da Sprint 18 traz "2 Blocked" no slide de ponto de partida e
  "os 8 bloqueados" no slide de combinados. Os dois estão certos em bases diferentes —
  2 entre os 67 itens sem subtarefa, 8 contando subtarefas — mas a página não diz isso,
  e quem lê encontra uma contradição.
- **Decisão:** todo número de item declara a base na mesma frase.
- **Status:** Vigente
