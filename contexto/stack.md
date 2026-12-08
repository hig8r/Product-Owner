# Stack e Arquitetura

> ⚠️ **Status: conceitual.** O Bitbucket **não está conectado** à busca de código do Atlassian
> (`PERMISSION_DENIED — Requested cloud has no accessible search resources`, verificado em 08/12/2026).
> Tudo abaixo vem de **documentos do Confluence**, não de leitura do código.
> O agente Tech Lead **declara essa limitação em toda análise** até isso mudar.

## O que sabemos `[DOC]`

| Área | O que consta |
|---|---|
| Estrutura | **Monorepo**, com proposta de evolução para microserviços (Confluence `158957647`) |
| Autenticação | **Keycloak** (v26.3.3), SSO entre TribeMD, Assist, Scriba e AI Center |
| CMS / back office | **Retool** — migração para multi-page + módulos (`158957654`, `158957658`) |
| Hospedagem | **OCI** documentada (`158957612`); propostas de GCP→Azure (`158957647`) |
| Pagamentos | Troca de **Cielo** por **Pagar.me**; análise de gateway Rede/Itaú |
| Busca semântica | **Vetor** — embeddings via gateway do AI Center, servidor de inferência próprio |
| IA de conteúdo | **Content Generator** — Whisper + FastAPI (`158957674`) |
| Deploy | Regras de versionamento, conflito e rollback em `158957638` |
| Ambientes | Nove ambientes de conteúdo gerenciados pelo Retool |
| Feature flags | Estrutura nova entregue no Q4 (TRIB-1385 a 1388) |

## Repositório citado `[DOC]`
`TribeMD/doctors-tribemd` — MD Explorer / Base de relacionamento, produção em `mdexplorer.tribemd.com`

## Diagnóstico do acesso a código — conclusivo em 08/12/2026

Indexação **está ligada**: Admin → Conectores → Code context mostra o workspace Bitbucket
`bippassistant` com status `Done`.

Mesmo assim, **nenhuma operação de código alcança o repositório** a partir desta conexão:

| Teste | Resultado |
|---|---|
| `searchCode` | `403 PERMISSION_DENIED — Requested cloud has no accessible search resources` |
| `scanCodeRepo` · repo inventado | `404 not_found: repository` |
| `scanCodeRepo` · **repo real** `tribe-md-backend`, branch `main` | `404 not_found: repository` |
| `scanCodeRepo` · **repo real** `tribe-md-backend`, branch `master` | `404 not_found: repository` |

O erro nomeia o **repositório** como não encontrado, não o commit, e é idêntico para um nome
real e um inventado. Conclusão: o índice do `Code context` serve ao **Rovo dentro da interface
Atlassian**, mas não está acessível à conexão usada por este sistema de agentes.
**Não é problema de nome de repositório nem de branch**, e não se resolve indexando mais nada.

> Correção de uma leitura anterior: o 404 chegou a ser interpretado como "acesso funciona, falta
> o nome certo". Com um nome real testado, essa hipótese caiu.

## Caminhos para destravar

| Caminho | Situação | Esforço |
|---|---|---|
| **Espelhar repositórios no GitHub** | ✅ comprovado — o acesso GitHub já funciona nesta sessão | Configurar mirror no Bitbucket Pipelines, uma vez por repo |
| Revisar licença / escopo de busca do Rovo para o site | ❓ não verificado | Depende do plano Atlassian |
| Reconectar o conector Atlassian com escopo de código | ❓ não verificado | Settings → Conectores no claude.ai |

Enquanto nenhum deles for feito, o agente Tech Lead opera em `[CONCEITUAL]`, como manda a
decisão D-004.

## A preencher após a conexão
- [ ] Lista de repositórios e o que cada um faz
- [ ] Linguagens e frameworks por serviço
- [ ] Banco de dados: SGBD, migrations, quem acessa
- [ ] Contratos de API e versionamento
- [ ] Observabilidade e alertas
- [ ] Dívida técnica mapeada
