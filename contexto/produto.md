# Produto — TribeMD

> Fonte: Playbook TribeMD 2026 (extração do Jira em 03/12/2026) + board TRIB.
> `[FATO]` = verificado no Jira. `[DOC]` = vem do playbook/Confluence, não re-verificado.

## O que é
Ecossistema de produtos digitais para o mercado de saúde — conteúdo, educação, comunidade,
eventos e serviços financeiros para médicos. Board principal: **TRIB — TribeMD Portal**.

Boards fora do escopo do TRIB: **BA** (TribeMD Assist) e **POR** (App Paciente). `[DOC]`

## Produtos e épicos `[DOC]`

| Produto | Épico(s) | O que é | Horas apontadas (jul–dez/2026) |
|---|---|---|---|
| **TribeMD On** | TRIB-948 | Plataforma de streaming da saúde | 1.505,2 |
| **Plataforma TribeMD** | TRIB-678, 842, 3, 941, 1012, 840, 1368, 1072, 1073, 836, 1067, 1421 | Melhorias, redesign, Carelines, eventos, filtro, publicidade | 358,1 |
| **TribeMD Academy** | TRIB-1101, TRIB-72 | Formações e jornada de aprendizado | 249,0 |
| **Propor Health** | TRIB-185, 1419, 1047 | Site, mobile e Find a Doctor | 92,0 |
| **Portal do Paciente** | TRIB-671 | Apoio ao App Paciente | 91,0 |
| **Med.IQ** | TRIB-4 | Gerador de conteúdo com IA | 85,0 |
| **TribeMD Connect** | TRIB-186 | Grupos de discussão / comunidade | 60,5 |
| **MDCheck** | TRIB-1065 | Plataforma de check-in em eventos | 53,0 |
| **Engenharia e infra** | TRIB-679, TRIB-5 | Microserviço e arquitetura | 44,0 |
| **CMS Retool** | TRIB-37, 1048, 1390 | Back office de conteúdo | 40,0 |
| **Eurolatino** | TRIB-844 | Site de evento | 30,0 |
| **MDOne** | TRIB-1070, 435, 843 | Banking para o médico / nota fiscal | 16,0 |
| **Design System** | TRIB-1325 | Design system dos produtos | 16,0 |
| **Vetor** | TRIB-1299 | Busca semântica | 8,5 |
| **Extrator de exames** | TRIB-1068 | Extração de exames | 2,0 |

Outros produtos citados sem card no TRIB: **Cred**, **AI Prime**, **BCRI**, **Hemomeeting**,
**TribeMD US**, **Decision Point**, **TribeMD Products**. `[DOC]`

## Números de 2026 `[DOC]`

| Indicador | Valor |
|---|---|
| Tarefas criadas | 1.068 |
| Tarefas concluídas | 835 |
| Histórias concluídas | **225** (ver ressalva abaixo) |
| Itens em aberto | 386 |
| Itens no projeto inteiro | 1.431 |
| Bugs registrados / resolvidos | 125 / 123 |
| Horas apontadas | 2.650,3 em 190 tarefas |

### Composição do que foi criado
Subtarefa 565 (53%) · História 257 (24%) · Bug 125 (12%) · Tarefa 64 (6%) · Épico 57 (5%)

### Entrada contra saída, por trimestre

| Trimestre | Criadas | Concluídas | Histórias concluídas | Saldo do backlog |
|---|---|---|---|---|
| Q1 | 151 | 165 | 49 | −14 |
| Q2 | 131 | 138 | 22 | −7 |
| Q3 | 392 | 280 | 88 | +112 |
| Q4 (até 03/12) | 394 | 252 | 66 | +142 |

> **Leitura:** a partir de julho a entrada de demanda passou a superar a capacidade de entrega.
> O backlog cresceu +254 itens no segundo semestre.

### Bugs por trimestre
Q1 17 · Q2 50 · Q3 51 · Q4 7

## ⚠️ Ressalvas sobre esses números — ler antes de reusar

1. **"835 concluídas = 78% do que entrou" é framing incorreto.** São populações diferentes:
   concluídas inclui itens criados antes de 2026. O próprio método do playbook admite isso.
   O par correto é saldo do backlog por trimestre.
2. **"257 histórias concluídas" está errado.** 257 é o número de histórias **criadas**
   (24% da composição). A soma trimestral de histórias concluídas é **225**.
3. **Q4 é trimestre parcial** (01/10 a 03/12, ~2/3 do período). Comparar com trimestres
   cheios subestima o Q4 em todos os gráficos.
4. **Queda de bugs de 38,2% para 1,8% está inflada pelo denominador.** O Q2 teve 131 itens
   criados e o Q4 teve 394. A queda absoluta (50 → 7) é real; a atribuição ao "processo novo"
   é hipótese, não fato — bug registrado não é o mesmo que bug existente.
5. **Horas cobrem ~18% das tarefas.** 190 de 1.068. Produto com apontamento disciplinado
   parece caro; produto sem apontamento parece barato. Não usar para decisão de orçamento.
6. **Hora é atribuída ao trimestre de criação da tarefa**, não à data do lançamento.
   Por isso Q1/Q2 aparecem zerados. O gráfico "horas por trimestre" não é série temporal válida.

## Métricas que o time acompanha
Tarefas criadas · concluídas · histórias concluídas · saldo do backlog · bugs registrados
e resolvidos · horas apontadas por produto · participação de bugs no que entrou.

## A preencher
- [ ] Personas e seus problemas
- [ ] Métricas de produto (conversão, retenção, engajamento) — hoje só há métricas de board
- [ ] Restrições regulatórias (LGPD e dado de saúde)
