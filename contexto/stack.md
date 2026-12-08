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

## Como destravar o acesso a código
Um admin do `bipp.atlassian.net` conecta os repositórios do Bitbucket à busca de código do
Atlassian. Feito isso, o Tech Lead passa a usar `searchCode`, `getCodeFile`, `scanCodeRepo`
e `listCodeDirectory`, e esta página deixa de ser conceitual.

## A preencher após a conexão
- [ ] Lista de repositórios e o que cada um faz
- [ ] Linguagens e frameworks por serviço
- [ ] Banco de dados: SGBD, migrations, quem acessa
- [ ] Contratos de API e versionamento
- [ ] Observabilidade e alertas
- [ ] Dívida técnica mapeada
