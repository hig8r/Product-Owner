# Épicos — inventário e regra de uso

> `[FATO]` levantado via JQL em 08/12/2026: **78 épicos no projeto TRIB**.
> **77 em `Tarefas pendentes` · 1 em `DEV | QA` · 0 concluídos.**
> Campo **Produto (`customfield_10388`) vazio em 100% dos épicos.**

## Por que isso importa

Sem épico concluído não existe **unidade contável de entrega**. Foi o que obrigou o relatório
anual de 2026 a eleger "41 entregas" manualmente e a agrupar épico→produto à mão.
Fechar épico resolve os dois problemas de uma vez.

## Os dois tipos de épico — a distinção que decide tudo

O board mistura duas coisas sob o mesmo tipo. Tratar as duas igual quebra o relatório.

### 🎯 Épico de ENTREGA — tem fim, pode fechar
Entrega algo nomeável e acaba. Fechar quando todos os filhos estiverem concluídos.

TRIB-1417 Hemomeeting · TRIB-844 Lançar site Eurolatino · TRIB-1047 Find a Doctor ·
TRIB-1065 Plataforma de check-in · TRIB-1299 Vetor · TRIB-1101 Novo Academy ·
TRIB-837 Página de pós-graduação · TRIB-838 Página de aprendizado perpétuo ·
TRIB-839 Página de curso livre · TRIB-1067 Página de imunologia · TRIB-227 Página de assinatura ·
TRIB-69 Gateway · TRIB-1070 NF · TRIB-1036 Termos MDOne · TRIB-842 Filtrão · TRIB-841 Search ·
TRIB-1019 Microsoft Clarity · TRIB-211 Recombee · TRIB-1394 SSO · TRIB-1171 Unificar autenticação ·
TRIB-1398 Cache da plataforma · TRIB-1389 Prevenção de invasores · TRIB-1048 Retool multi-page ·
TRIB-1390 Retool por Jornada · TRIB-1080 Tribe Decision Room · TRIB-1068 Extrator de exames ·
TRIB-1066 Sistema de chamado · TRIB-511 QUIZ · TRIB-437 Compra de ingressos · TRIB-361 Home US ·
TRIB-1146 Transparência BCRI · TRIB-1298 Padronizar nomenclatura · TRIB-1325 Design Systems ·
TRIB-1421 Padrão de e-mails · TRIB-1419 ProporHealth Mobile · TRIB-1071 Avatar ·
TRIB-1069 Perfil parceiro · TRIB-1032 MDLife · TRIB-1064 Bitbucket

### ♾️ Épico CONTÍNUO — não fecha, é container de produto ou de área
Nunca termina. **Nunca fechar automaticamente**, mesmo com zero filhos abertos.

TRIB-948 TribeMD On · TRIB-678 Melhorias Plataforma · TRIB-37 Melhorias Retool ·
TRIB-43 Melhorias BCRI · TRIB-331 Melhorias Cred · TRIB-845 Melhorar o ProporHealth ·
TRIB-1012 Melhorar a experiência de eventos · TRIB-635 Melhoria de Processo · TRIB-5 Arquitetura ·
TRIB-679 Microserviço · TRIB-355 Documentação · TRIB-512 Automações · TRIB-495 Publicidade ·
TRIB-542 Desempenho · TRIB-356 Tagueamento · TRIB-573 Categorização & Tags · TRIB-186 Grupos de
Discussão · TRIB-648 Comunidades · TRIB-213 Moderação · TRIB-185 ProporHealth · TRIB-671 Portal do
Paciente · TRIB-183 Keycloak · TRIB-182 Resource Center · TRIB-184 Webinars · TRIB-72 Jornada
Academy · TRIB-4 Gerador de conteúdo · TRIB-3 Novo Design · TRIB-2 Direct CRED · TRIB-219
Ambientes Cred · TRIB-420 AI Prime · TRIB-435 / TRIB-843 Banking · TRIB-840 Novas áreas de
publicidade · TRIB-836 Personalizar perfil · TRIB-941 Carelines · TRIB-1072 Divulgar produtos ·
TRIB-1073 Captar atenção · TRIB-1368 Campanhas sazonais · TRIB-1395 Meta

> ⚠️ **Esta classificação é proposta minha, não confirmada pelo Higor.** Foi feita pelo nome.
> Épico cujo nome começa com "Melhorias", "Melhorar" ou que nomeia um produto inteiro é contínuo.
> Antes de qualquer fechamento automático, o Higor revisa a lista.

## Como marcar o tipo no board
Opções, em ordem de preferência:
1. **Label** `epico-entrega` / `epico-continuo` — reversível, não exige mudança de schema.
2. Campo **Tipo de Entrega** (`customfield_10387`) no próprio épico.

## Regra de fechamento — só para épico de ENTREGA

Fecha quando **todas** estas condições forem verdadeiras:
1. Todos os filhos diretos (História, Tarefa, Bug) estão em `PROD | DEPLOY` ou `Concluído`;
2. Todas as subtarefas desses filhos também;
3. Nenhum filho em `Blocked`;
4. O épico está marcado como **de entrega**;
5. O Higor aprovou o lote.

> Subtarefa é filha da história, não do épico. A checagem desce dois níveis.

## Pendência que trava o relatório por produto
**Produto vazio em 78 de 78 épicos.** Enquanto não for preenchido, o agrupamento
épico→produto continua manual, mesmo com os épicos fechando corretamente.
Correção sugerida: preencher `customfield_10388` nos 78 épicos, uma vez.

## Entregas já concluídas segundo o playbook de 2026, com épico ainda aberto
TRIB-4 (Gerador de conteúdo, Q1) · TRIB-3 (Novo Design, Q1) · TRIB-69 (Gateway, Q1) ·
TRIB-420 (AI Prime, Q1) · TRIB-185 (Redesign ProporHealth, Q2) · TRIB-437 (Eventos pagos, Q2)
— entre outras. Candidatas a fechamento retroativo, com a data de resolução correta.
