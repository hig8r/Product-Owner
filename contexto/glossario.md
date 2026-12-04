# Glossário

> Dois blocos: **negócio** (domínio da TribeMD) e **técnico** (para mentoria do PO).
> Regra: todo agente que usar um termo técnico pela primeira vez na conversa **explica** e, se for novo, **registra aqui** via memória.

## Termos de negócio (TribeMD)
| Termo | Significado | Observação |
|---|---|---|
| _(a preencher)_ | | |

## Termos técnicos — base de mentoria
| Termo | Explicação em linguagem de PO |
|---|---|
| **Endpoint** | Um "endereço" da API que o sistema expõe para receber pedidos. Ex.: `POST /pacientes` é o endereço usado para criar um paciente. |
| **Payload** | O conteúdo que viaja no pedido ou na resposta — os dados em si, normalmente em JSON. |
| **Controller** | A camada que recebe o pedido que chega pela API, valida o básico e repassa. É a "recepção". |
| **Service** | A camada onde moram as regras de negócio. É o "cérebro" da operação. |
| **Repository** | A camada que conversa com o banco de dados. É o "arquivista". |
| **Middleware** | Código que roda **antes** do pedido chegar ao destino — ex.: verificar se o usuário está logado. É o "porteiro". |
| **Query** | Uma consulta ao banco de dados. Query lenta = tela lenta. |
| **Índice (index)** | Estrutura que acelera consultas no banco, como o índice remissivo de um livro. Acelera leitura, encarece escrita. |
| **Migration** | Script versionado que altera a estrutura do banco (criar tabela, adicionar coluna). Permite que todos os ambientes tenham a mesma estrutura. |
| **Autenticação** | Provar **quem** você é (login). |
| **Autorização** | Definir **o que** você pode fazer (permissões). São coisas diferentes — confundir as duas gera falha de segurança. |
| **Cache** | Guardar um resultado já calculado para não recalcular. Deixa rápido, mas pode servir dado desatualizado. |
| **Webhook** | O sistema externo **avisa o nosso** quando algo acontece, em vez de ficarmos perguntando. É o "me liga quando chegar". |
| **Idempotência** | Repetir a mesma operação não causa efeito duplicado. Essencial em pagamento e integração. |
| **Regressão** | Algo que funcionava e parou de funcionar por causa de uma mudança nova. |
| **Acoplamento** | O quanto uma parte do sistema depende da outra. Muito acoplamento = mudar uma coisa quebra outra. |
| **Feature flag** | Chave que liga/desliga uma funcionalidade sem precisar de novo deploy. |
| **Rate limit** | Limite de quantas chamadas são aceitas em um período, para proteger o sistema. |
