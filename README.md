# Product Owner — sistema de agentes

Base de conhecimento e agentes de Product Ownership + Tech Lead do **Higor Santos (TribeMD)**.

## Estrutura

```
Product Owner/                  (atalho curto: /home/user/po)
├── PRODUCT-OWNER.md            ← agente principal / orquestrador
├── agentes/                    ← um arquivo por agente = uma janela de contexto
│   ├── story.md       planning.md    review.md
│   ├── project.md     daily.md       tech-lead.md
├── contexto/                   ← compartilhado, somente leitura para os especialistas
│   ├── perfil.md               (preenchido)
│   ├── produto.md              (a preencher)
│   ├── stack.md                (a preencher — só o /techlead propõe)
│   ├── processo.md             (a preencher)
│   └── glossario.md            (base técnica já populada)
├── memoria/                    ← aprendizado acumulado
│   ├── <agente>.md             append-only, escrito pelo próprio agente
│   ├── consolidado.md          escrito só pelo /po
│   └── decisoes.md             ADR-lite
└── templates/
    ├── historia-usuario.md  explicar-ao-dev.md  checklist-validacao.md
```

## Comandos

| Comando | Agente | Usa quando |
|---|---|---|
| `/po` | **Product Owner** | Demanda ampla, ambígua ou que atravessa agentes. Consolida a memória. |
| `/story` | Story | Virar demanda em história, regras e critérios de aceite |
| `/planning` | Planning | Preparar refinamento e Planning: DoR, pauta, quebra |
| `/review` | Review | Validar entrega e preparar Sprint Review |
| `/project` | Project | Backlog, roadmap, priorização, OKR/KPI |
| `/daily` | Daily | Status do sprint, impedimentos, ações do dia |
| `/techlead` | Tech Lead | Arquitetura, banco, API, risco técnico, mentoria |

Definidos em `/home/user/.claude/commands/`.

## Regra de isolamento

Cada agente especialista lê **apenas**: o próprio arquivo em `agentes/`, a pasta `contexto/` e a própria memória.
**Só o `/po` lê tudo.** É isso que impede o agente de Planning de se comportar como o de Review.

## Fluxo da memória

```
especialista atua → grava REGISTRO DE APRENDIZADO em memoria/<agente>.md
                                   ↓
/po lê tudo → classifica [FATO] / [HIPÓTESE] / [RECOMENDAÇÃO]
                                   ↓
[FATO] → contexto/*.md      decisão → memoria/decisoes.md      resumo → consolidado.md
```

## Como usar na sua máquina

```bash
git clone https://github.com/hig8r/product-owner.git
cd product-owner
claude
```

Os comandos ficam em `.claude/commands/` **dentro do repositório** e usam caminhos relativos à raiz.
Por isso: rode o `claude` a partir da raiz do repositório, para que `/po`, `/story`, `/techlead` etc. encontrem os arquivos de contexto.

Se quiser os agentes disponíveis em qualquer pasta, copie para o escopo global:

```bash
cp .claude/commands/*.md ~/.claude/commands/
```

Nesse caso, troque os caminhos relativos pelo caminho absoluto do repositório na sua máquina.

## Memória e versionamento

A memória é versionada de propósito. Depois de uma sessão em que os agentes aprenderam algo:

```bash
git add memoria/ contexto/
git commit -m "memoria: consolidação da sprint X"
git push
```

Assim dá para auditar quando um `[FATO]` entrou em `contexto/` e voltar atrás se ele se mostrar errado.
