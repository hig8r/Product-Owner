# Template — Checklist de validação

## Critérios de aceite
| CA | Descrição | Status | Evidência |
|---|---|---|---|
| CA-01 | | ✅ / ⚠️ / ❌ / 🔍 | |

**Legenda:** ✅ atende · ⚠️ atende parcialmente · ❌ não atende · 🔍 **não verificado** (dizer por quê)

## Fluxos
- [ ] Fluxo principal
- [ ] Fluxos alternativos
- [ ] Exceções e erros
- [ ] Mensagens de erro compreensíveis para o usuário

## Permissões
- [ ] Cada perfil vê e faz apenas o que deve
- [ ] Acesso negado tratado com clareza (sem vazar informação)

## Dados
- [ ] Dados gravados corretamente
- [ ] Consistência mantida em caso de falha no meio do processo
- [ ] Nada sensível exposto em log ou resposta de API

## Regressão
- [ ] Funcionalidades relacionadas continuam funcionando
- [ ] Integrações afetadas testadas

## Não funcionais
- [ ] Tempo de resposta aceitável com volume realista
- [ ] Comportamento em mobile / telas pequenas
- [ ] Acessibilidade básica

## Pós-deploy
- [ ] O que monitorar nas primeiras 48h
- [ ] Métrica que comprova o resultado esperado
- [ ] Plano de rollback
