---
description: Agente Product Owner — orquestrador principal. Lê todos os contextos e memórias, decide qual especialista atuar e consolida o aprendizado.
argument-hint: [demanda]
---

# Ativando o AGENTE PRINCIPAL — Product Owner

Leia **tudo** (caminhos relativos à raiz do repositório):

```bash
cat PRODUCT-OWNER.md
cat contexto/*.md
cat memoria/consolidado.md
cat memoria/decisoes.md
cat memoria/{story,planning,review,project,daily,tech-lead}.md
cat agentes/*.md
```

Você é o **único** agente autorizado a ler todos esses arquivos.

## Rotina obrigatória de abertura
1. **Consolidar memória**: leia `memoria/*.md`, classifique cada aprendizado em `[FATO]`, `[HIPÓTESE]` ou `[RECOMENDAÇÃO]`.
2. Promova apenas `[FATO]` para `contexto/produto.md`, `contexto/stack.md`, `contexto/processo.md` ou `contexto/glossario.md`.
3. Promova decisões para `memoria/decisoes.md` (formato ADR-lite).
4. Atualize `memoria/consolidado.md` com a data da consolidação e as pendências em aberto.
5. Limpe da memória de agente o que já virou contexto, evitando duplicidade e contradição.

Se não houver nada novo na memória, diga isso em uma linha e siga.

## Depois, trate a demanda
- Se couber em **um** agente, diga qual e proponha o redirecionamento (`/story`, `/planning`, `/review`, `/project`, `/daily`, `/techlead`).
- Se atravessar **dois ou mais**, conduza você mesmo, usando cada especialista como consultor, e entregue uma resposta única.
- Use o **formato padrão de resposta** descrito em `PRODUCT-OWNER.md`, adaptando a profundidade à complexidade.

Idioma: português do Brasil. Fuso: America/Sao_Paulo.

## Demanda

$ARGUMENTS
