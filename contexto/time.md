# Time — composição e carga

> `[FATO]` levantado via JQL na Sprint 18 (id `1675`) em 08/12/2026, 77 itens.
> Mantido pelo agente `/time`. Papéis inferidos da função exercida nos cards, **não confirmados**.

## Composição

| Pessoa | accountId | Papel inferido | Itens na Sprint 18 |
|---|---|---|---|
| Thiago Mira Simandi | _(a capturar)_ | Dev | **17** |
| Levi Yuki Utima | `712020:444c9c69-c14e-47a5-b227-10488e361029` | Dev | 14 |
| Jean de Castro Aleixo | `712020:c4dd7b7a-ec4d-495c-b76f-3133b970833d` | Dev / Infra | 13 |
| Eric Santos | `712020:a3243b7b-d6a1-4cc2-971e-cb51e32d2af2` | Dev (Retool, deploy) | 12 |
| kayky.santos | _(a capturar)_ | Dev | 11 |
| Yohana Mayra | _(a capturar)_ | Dev | **7** |
| Dalton Kakuda | `712020:b3e3608c-ddb4-4371-a599-e8bc82f1eec5` | **Designer** | 1 como responsável · **34 como Designer** |
| Nyikholas Seiji T. Ferreira | `712020:09548baa-50be-4b22-b52d-44db6369eec2` | **QA** | 1 como responsável · **59 como QA** |
| Victor Hugo N. Santos | `712020:813860ac-7098-4c98-8ca0-78f1df2bb3fb` | QA (projeto BA) | 1 |
| Higor Santos | `712020:9d11a6b0-f48a-42e7-a083-ef5866124e31` | **Product Owner** | — |

**6 devs · 1 designer · 1 QA · 1 PO.**

## Leitura da carga — Sprint 18

- Amplitude: **17 a 7** entre o maior e o menor. Thiago carrega 2,4× o volume de Yohana.
- **Contagem de item não é carga real.** Um card de infraestrutura e um ajuste de texto contam
  igual. Só o `/techlead` consegue ponderar por complexidade.
- Dalton é Designer em **34 dos 77** (44%) — gargalo estrutural de uma pessoa só.
- Nyikholas é QA em **59 dos 77** (77%) — gargalo ainda maior, e no fim do fluxo.

> ⚠️ Esses números dizem **quanto**, não **se é demais**. Férias, alocação em outro board,
> senioridade e contexto prévio não estão aqui. Nenhum agente propõe redistribuição sem o Higor
> confirmar essas variáveis.

## Posição da Sprint 18 em 08/12/2026 `[FATO]`

| Status | Itens | % |
|---|---|---|
| Em andamento | 31 | 40% |
| HML \| APPROVED | 26 | 34% |
| Tarefas pendentes | 12 | 16% |
| Blocked | 4 | 5% |
| PROD \| DEPLOY | 3 | 4% |
| DEV \| QA | 1 | 1% |
| **Total** | **77** | |

Nenhuma subtarefa está associada à sprint — todas as 77 são História (63), Tarefa (12) ou Bug (2).

### Comparação com a abertura da sprint (Playbook de Planning, 30/11)

| | Abertura | Hoje | Δ |
|---|---|---|---|
| Itens | 67 | **77** | +10 |
| Pendentes | 28 | **12** | −16 |
| Em andamento | 25 | 31 | +6 |
| HML \| APPROVED | 4 | **26** | +22 |
| Blocked | 2 | **4** | +2 |

> O crescimento de +10 itens estava combinado na Planning. O salto de HML é o movimento real
> da sprint. **Blocked dobrou** e isso não estava previsto — ver os quatro cards abaixo.

### Bloqueados em 08/12/2026
| Card | Responsável | Produto |
|---|---|---|
| TRIB-953 | Levi Yuki Utima | TribeON — espera o login único (TRIB-1319) |
| TRIB-1060 | Yohana Mayra | TribeON |
| TRIB-1354 | Jean de Castro Aleixo | — |
| TRIB-1426 | Thiago Mira Simandi | Plataforma |

> Combinado 03 da Sprint 18: `Blocked` só com o motivo escrito no card. Verificar se os quatro cumprem.

## Distribuição por produto — Sprint 18
Plataforma 27 · TribeON 19 · sem produto **13** · Retool 5 · ProporHealth 5 · Check-in 3 ·
Hemomeeting 1 · Infraestrutura 1 · MDLife 1 · Jira 1 · Sistema de Chamados 1

> **13 itens sem o campo Produto preenchido** (17%). Isso quebra qualquer relatório por produto.

## A confirmar com o Higor
- [ ] Papéis reais e senioridade de cada pessoa
- [ ] Quem está de férias, afastado ou alocado em outro board
- [ ] Capacidade esperada por sprint (em pontos, itens ou horas)
- [ ] Dalton e Nyikholas atendem outros boards além do TRIB?
