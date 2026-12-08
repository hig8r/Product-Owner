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

## Diagnóstico do acesso a código — 08/12/2026

Indexação **está ligada**: Admin → Conectores → Code context mostra o workspace Bitbucket
`bippassistant` com status `Done`.

Mas as duas famílias de operação se comportam de forma diferente:

| Operação | Resultado | Leitura |
|---|---|---|
| `searchCode` (busca semântica) | `403 PERMISSION_DENIED — Requested cloud has no accessible search resources` | Bloqueado no nível do site |
| `scanCodeRepo` (acesso direto) | `404 not_found — repository bippassistant/<nome>` | **Funciona.** O 404 é nome errado, não permissão |

> A diferença importa: **leitura direta de repositório funciona**. Só a busca semântica está
> barrada. Com os nomes corretos dos repositórios, o Tech Lead já consegue navegar e ler código
> com `scanCodeRepo`, `listCodeDirectory` e `getCodeFile` — sem depender do `searchCode`.

### O que falta
1. **Nomes (slugs) dos repositórios** e o branch padrão de cada um.
2. Confirmar se o código dos produtos do **TRIB** está no workspace `bippassistant` ou em outro.
   `bippassistant` sugere TribeMD Assist, que é o projeto **BA** — fora do escopo do TRIB.
   Se for outro workspace, ele também precisa aparecer em Code context com status `Done`.
3. Para destravar o `searchCode`, verificar a licença/entitlement de busca do Rovo para o site.

## A preencher após a conexão
- [ ] Lista de repositórios e o que cada um faz
- [ ] Linguagens e frameworks por serviço
- [ ] Banco de dados: SGBD, migrations, quem acessa
- [ ] Contratos de API e versionamento
- [ ] Observabilidade e alertas
- [ ] Dívida técnica mapeada
