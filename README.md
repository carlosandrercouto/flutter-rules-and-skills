# Flutter Rules and Skills

Coleção de skills genéricas para projetos Flutter, prontas para uso com assistentes de IA (Claude, Gemini, etc.). Cada skill é um protocolo completo e autocontido que padroniza um fluxo de trabalho, garantindo consistência e qualidade independente do projeto.

> **100% genéricas.** Nenhuma skill referencia projeto, ferramenta de gestão ou arquitetura específica. Funcionam com qualquer stack Flutter (BLoC, Riverpod, Provider, GetX, MobX, etc.) e qualquer ferramenta (Jira, Monday, ClickUp, GitHub, GitLab, Bitbucket).

## Skills

### 🛡️ [trabalho-seguro](.agents/skills/trabalho-seguro/SKILL.md)

Protocolo de segurança para qualquer alteração no código. Garante que o assistente nunca quebre o que funciona.

- Checklist de kickoff (branch, estado do repo, contexto do projeto)
- Gates de segurança: `flutter analyze` limpo + `flutter test` verde antes de reportar "pronto"
- Stop-and-ask: lista de ações que **nunca** devem ser feitas sem permissão explícita (push, merge, delete branch, alterar .env)
- Auto-detecção de arquitetura e dependências do projeto

**Quando ativa:** toda tarefa que envolva alterar código. É a base de todas as outras skills.

| Arquivo | Descrição |
|---------|-----------|
| `SKILL.md` | Protocolo principal |
| `references/kickoff-checklist.md` | Checklist completo de início de tarefa |
| `references/stop-and-ask.md` | Lista de ações bloqueadas sem permissão |

---

### 📝 [abrir-pr](.agents/skills/abrir-pr/SKILL.md)

Monta o título + corpo da PR já preenchidos a partir do contexto do trabalho feito, prontos para colar no GitHub/GitLab/Bitbucket.

- Título em português (Conventional Commits: `<tipo>(<escopo>): <resumo>`)
- Corpo em português humano, tom simples (Resumo, Alterações, Testes Realizados, Como testar e Evidências de Sucesso / Falha e reload)
- Auto-detecção de template de PR (`.github/PULL_REQUEST_TEMPLATE.md` ou equivalente)
- Modelo padrão embutido caso o projeto não tenha template
- Suporte a `gh pr create` (GitHub) e `glab mr create` (GitLab)
- Sem travessão, sem emoji

**Quando ativa:** "monta a PR", "prepara a PR", "gera o texto da PR", "descrição da PR".

---

### 🔍 [revisar-pr](.agents/skills/revisar-pr/SKILL.md)

Code review de PR com foco em **bugs de verdade**, não lista exaustiva de estilo. A maior e mais detalhada skill da coleção (410 linhas).

- **Dois modos:** PR (review de outro dev via `gh`/`glab`) e Local (self-review antes de abrir PR)
- **Duas entregas:** levantamento técnico detalhado + mensagem pronta para colar no MR
- Triagem inteligente: prioriza controller/use cases → data sources → DI/rotas → widgets
- Checklist P1 completo: Result/Either mal usado, HTTP que não lança, async+UI sem `mounted`, ciclo de vida, DI/rotas, parsing defensivo
- Reconhecimento genuíno de decisões bem tomadas (mesmo rigor que achado de bug)
- Achados de contexto: conflitos com frentes paralelas, tokens duplicados, compliance de loja

**Quando ativa:** "revisa a PR #123", "faz o code review", "revisa minha branch local".

---

### 💬 [comentarios-task-commits](.agents/skills/comentarios-task-commits/SKILL.md)

Dois registros que nunca se misturam: comentário de task (humano) e mensagem de commit (técnica).

**Comentário de task** (Jira, Monday, ClickUp, Trello, Linear, Asana):
- Português, leve, sem jargão técnico
- Primeira pessoa do singular ("Ajustei", "Validei", "Corrigi")
- Formato: **título em negrito** + descrição em blockquote
- Adaptação por ferramenta (ex.: Jira usa `{quote}`, Asana usa rich text)

**Mensagem de commit:**
- Inglês, Conventional Commits
- Corpo técnico detalhado com seção Evidence
- Sem travessão, sem emoji

**Quando ativa:** "escreve pro jira/monday", "comentário da tarefa", "pode commitar", "faz o commit".

---

### 🏷️ [criar-commit-cz](.agents/skills/criar-commit-cz/SKILL.md)

Gera o texto de commit no formato específico do Commitizen (`cz`): tipo, escopo, título e descrição longa **em quatro saídas separadas**, prontas para colar nos prompts do `cz`.

- Tipo em bloco separado (para selecionar com setas no terminal)
- Escopo isolado (sem parênteses ou dois pontos, pronto para o campo de escopo do `cz`)
- Título curto apenas com a descrição no imperativo (sem repetir tipo ou escopo)
- Descrição longa em português, com verbos no imperativo
- Quebra de linha vira `|` (o campo do `cz` trata Enter como envio)

**Quando ativa:** **somente** quando o usuário menciona commitizen/cz explicitamente. Pedidos genéricos de commit usam a skill `comentarios-task-commits`.

---

### 🧪 [escrever-testes](.agents/skills/escrever-testes/SKILL.md)

Sistema completo de testes para Flutter: scaffold automático, moldes prontos (AAA / Given-When-Then) e meta de cobertura LCOV **>= 90%** alinhada com a skill `valide-testes-unitarios`.

- **8 moldes** (M1 a M8): use case, repository, model/mapper (`fromJson`), controller/cubit (estados + side effects), page/widget (render + interação + navegação + analytics), integração (`test/integration_tests/` e `integration_test/`), clock injetável e DI/GetIt
- **Script `scaffold_tests.py`**: escaneia o módulo e gera os esqueletos de teste com imports reais e TODOs
- **Script `coverage_report.py`**: relatório interativo em HTML com barras empilhadas por arquivo, busca, filtros e cartão PNG por módulo
- Regras duras: mock só de interface (`mocktail`), nunca API real no run padrão, sempre Success E Failure, validação de estados + side effects e cobertura agregada >= 90% sem testes artificiais

**Quando ativa:** "escreve os testes", "testa o use case", "cobre com testes", "aumenta a cobertura para 90%".

| Arquivo | Descrição |
|---------|-----------|
| `SKILL.md` | Protocolo principal e requisitos por camada |
| `references/moldes.md` | Moldes M1 a M8 com código completo |
| `references/mocktail.md` | Guia de mocktail: API, regras e armadilhas |
| `references/checklist-dod.md` | Definition of Done por escopo/PR (meta >= 90%) |
| `references/cobertura.md` | Como gerar, filtrar por escopo e garantir >= 90% no LCOV |
| `scripts/scaffold_tests.py` | Gerador de esqueletos de teste |
| `scripts/coverage_report.py` | Relatório de cobertura interativo (terminal + HTML) |

---

### ✅ [valide-testes-unitarios](.agents/skills/valide-testes-unitarios/SKILL.md)

Valida de ponta a ponta os testes unitários, de widget/page e integrados de um domínio, módulo ou submódulo/feature Flutter, garantindo **no mínimo 90% de cobertura agregada de linha (LCOV)** no escopo alvo.

- **Resolução de contexto:** identifica workspace, package (`pubspec.yaml`) e submódulo/feature alvo
- **Execução separada:** roda a suíte unitária (`test/<escopo>`) e os testes integrados (`test/integration_tests/` ou `integration_test/`) sem misturá-los
- **Auditoria LCOV >= 90%:** calcula a cobertura agregada apenas dos arquivos de produção do escopo alvo e lista arquivos individuais abaixo de 90%
- **Correção controlada:** preenche lacunas reais seguindo a skill `escrever-testes` (em até 3 ciclos), sem alterar código de produção para inflar percentual e sem criar testes artificiais para constantes

**Quando ativa:** "valide os testes", "valide os testes unitários", "rode os integrados", "confira a cobertura", "garanta 90% de cobertura".

---

### 📚 [assimilar-conhecimento-documentacao](.agents/skills/assimilar-conhecimento-documentacao/SKILL.md)

Lê um projeto, módulo ou feature especificada (ou assimila descobertas técnicas durante a conversa) e gera documentação sincronizada em **dois formatos**:

- **HTML em linguagem humana** (`doc-modulos/`): navegável por domínio, módulo e submódulo, ideal para consultas rápidas de devs e stakeholders
- **Markdown técnico para IA** (`ia-conhecimento/*.md`): estrutura canônica e densa com metadados, arquitetura, evidências e contratos técnicos para consulta rápida de agentes e RAG
- **Três modos de execução:** pontual (descoberta, módulo ou feature específica), incremental via git (`BASE..HEAD`) e varredura completa do projeto
- Estado e baseline por SHA persistidos em `.docstate.json` para evitar retrabalho

**Quando ativa:** "documenta o módulo X", "documenta essa feature", "assimile o conhecimento", "registre essa descoberta técnica", "atualize a documentação", "sincronize docs", "consolide a doc".

| Arquivo | Descrição |
|---------|-----------|
| `SKILL.md` | Protocolo principal (modos pontual, incremental e completo + saída dupla HTML e `.md`) |
| `references/baseline-git.md` | Sistema de baseline incremental e `.docstate.json` |
| `references/indice-hub.md` | Estrutura dos hubs HTML (`doc-modulos/`) e índice de `ia-conhecimento/` |

---

### 🔎 [consultar-documentacao-modulo](.agents/skills/consultar-documentacao-modulo/SKILL.md)

Recupera contexto arquitetural e técnico de um domínio, módulo, package ou feature a partir da documentação gerada antes de explorar o código-fonte.

- **Prioridade clara de leitura:** `.docstate.json` → fichas técnicas em `ia-conhecimento/*.md` → `context.md`/`README.md` → HTML humano (`doc-modulos/`) → confirmação pontual no código
- **Rastreabilidade explícita:** separa o que está **Documentado**, **Confirmado no código**, **Não documentado** e **Impacto para a tarefa**
- Evita varreduras desnecessárias do repositório e garante aderência às convenções e contratos já mapeados
- Somente leitura: nunca altera arquivos do projeto

**Quando ativa:** "busque informações sobre o módulo", "consulte a documentação do módulo", "qual API ou rota esse módulo usa", "como funciona esse package".

---

### ⚙️ [configurar-code-review](.agents/skills/configurar-code-review/SKILL.md)

Atua como Tech Lead Sênior especialista em Flutter/Dart para mapear a arquitetura do projeto e evoluir continuamente as diretrizes de revisão em `.agents/rules/code-review-rules.md`.

- **Inspeção inicial:** analisa `pubspec.yaml`, `analysis_options.yaml`, estrutura `lib/`/`test/` e módulos de referência para criar o baseline de regras
- **Aprendizado contínuo por PR:** traduz comentários de revisores humanos em diretrizes permanentes organizadas por categoria (Domínio, Dados, Apresentação, Null Safety, Performance e Convenções)
- **Orçamento controlado:** consolida regras sem duplicidade mantendo o arquivo abaixo de 24 KB

**Quando ativa:** "configure code review", "assimile conhecimento code review", "aprenda a fazer code review", "atualizar regras de review".

---

### 🧐 [fazer-code-review](.agents/skills/fazer-code-review/SKILL.md)

Auditoria técnica pragmática em Pull Requests ou branches locais como Tech Lead Sênior Flutter/Dart, guiada pelo contexto da task e por `.agents/rules/code-review-rules.md`.

- **Gates obrigatórios:** exige `.agents/rules/code-review-rules.md` configurado e coleta prévia do contexto/critérios de aceite da task antes de ler o diff
- **Auditoria em 3 pilares:** Clean Architecture (UI burra e domínio puro), boas práticas Dart (`async`/`mounted`, `Bad State`, Sound Null Safety, `final`/`const`, over-engineering/segurança) e efeitos colaterais/testes
- **Saída objetiva por gravidade:** achados em 🔴 Grave, 🟡 Médio e 🟢 Leve com localização exata e sugestão pronta de correção

**Quando ativa:** "faça code review da pr", "faça cr da pr", "faça cr", "faça code review da pr ... ja dei checkout na branch".

---

### 📋 [registrar-nova-skill](.agents/skills/registrar-nova-skill/SKILL.md)

Meta-skill: guia para criar novas skills seguindo o padrão desta coleção.

- Estrutura de pastas (`SKILL.md` + `references/` + `scripts/`)
- Frontmatter YAML obrigatório (name, description com gatilhos de ativação)
- Convenções de nomenclatura e organização

**Quando ativa:** "cria uma nova skill", "registra essa skill".

---

### 🤖 Squad de Desenvolvimento (Flutter + React/Vite)

Conjunto de 6 skills que funcionam como uma **squad de agentes** com papéis definidos, passando o trabalho de um para o outro via arquivos Markdown (handoff) e com **checkpoints humanos obrigatórios** entre as fases. Suporta projetos **Flutter** e **React + Vite + TypeScript** e três tipos de task, cada um com fluxo próprio:

- **`NEW_PROJECT`**: projeto do zero (fundação técnica + MVP)
- **`FEATURE`**: nova implementação em projeto existente
- **`BUGFIX`**: correção de bug em projeto existente (reprodução, causa raiz e teste de regressão)

| Skill | Papel | Entrega |
|-------|-------|---------|
| [squad-orchestrator](.agents/skills/squad-orchestrator/SKILL.md) | **Maestro**, orquestrador central (hub-and-spoke): nunca edita código nem escreve specs; apenas confere a branch, classifica a task, controla o `00-state.md`, conduz checkpoints e **delega** cada fase via `invoke_subagent` | `00-state.md` |
| [squad-pm](.agents/skills/squad-pm/SKILL.md) | PM Técnico: inspeciona o repo, entrevista você e escreve o PRD (com Fundação Técnica em projeto novo e Relato/Diagnóstico em bug). Também resolve dúvidas escaladas | `01-prd.md` |
| [squad-backend](.agents/skills/squad-backend/SKILL.md) | Backend Specialist (sob demanda quando `Envolve Backend: SIM`): APIs Node.js RESTful, Firebase (com MCP), bancos SQL/NoSQL, Redis/Elasticsearch, mocks Mockoon, validação via `curl` e triagem Front vs. Back | `01b-api-contract.md` |
| [squad-product-designer](.agents/skills/squad-product-designer/SKILL.md) | Product Designer (UX/UI): traduz o PRD (e o contrato real da API/Backend) em blueprint de telas, componentes e os 4 estados. Integra com Figma via MCP (Modo Leitura ou Criação), define o tema base em projeto novo e o antes/depois em bug visual | `02-ux-spec.md` |
| [squad-frontend](.agents/skills/squad-frontend/SKILL.md) | Senior Frontend & Mobile Developer: fundação do projeto (scaffold, lint, tema, testes), implementação de features e protocolo de correção de bug (teste que falha primeiro + correção mínima) | Código + testes |
| [squad-qa-cr](.agents/skills/squad-qa-cr/SKILL.md) | QA & Code Review: Gate 1 (análise estática) + Gate 2 (validação funcional), com verificações específicas de fundação, regressão e não reprodução do bug | `03-qa-report.md` |

As skills se apoiam em 3 **rules** em `.agents/rules/`:

| Rule | Aplica-se a |
|------|-------------|
| [architecture-flutter.md](.agents/rules/architecture-flutter.md) | Projetos com `pubspec.yaml` (camadas, estado, null-safety, testes obrigatórios) + padrão para projetos do zero |
| [architecture-react.md](.agents/rules/architecture-react.md) | Projetos com `package.json` React + Vite (TS estrito, hooks, acessibilidade, testes) + padrão para projetos do zero |
| [design-system.md](.agents/rules/design-system.md) | Ambas as stacks (tokens, Material 3 + Liquid Glass, estados obrigatórios, alvos de toque) |

**Quando ativa:** "/squad", "Maestro, ...", "inicia uma nova task", "vamos fazer a feature X com a squad", "cria um app do zero com a squad", "corrige esse bug com a squad". O ponto de entrada é sempre o `squad-orchestrator` (**Maestro**). Veja o passo a passo completo em [Como usar a Squad](#como-usar-a-squad).

---

## Estrutura

```
flutter-rules-and-skills/
├── LICENSE
├── NOTICE
├── README.md
├── .agents/
│   ├── rules/
│   │   ├── architecture-flutter.md
│   │   ├── architecture-react.md
│   │   ├── design-system.md
│   │   └── code-review-rules.md (gerado/atualizado por configurar-code-review no projeto alvo)
│   └── skills/
│       ├── trabalho-seguro/
│       │   ├── SKILL.md
│       │   └── references/
│       │       ├── kickoff-checklist.md
│       │       └── stop-and-ask.md
│       ├── abrir-pr/
│       │   └── SKILL.md
│       ├── revisar-pr/
│       │   └── SKILL.md
│       ├── comentarios-task-commits/
│       │   └── SKILL.md
│       ├── criar-commit-cz/
│       │   └── SKILL.md
│       ├── escrever-testes/
│       │   ├── SKILL.md
│       │   ├── references/
│       │   │   ├── moldes.md
│       │   │   ├── mocktail.md
│       │   │   ├── checklist-dod.md
│       │   │   └── cobertura.md
│       │   └── scripts/
│       │       ├── scaffold_tests.py
│       │       └── coverage_report.py
│       ├── valide-testes-unitarios/
│       │   └── SKILL.md
│       ├── assimilar-conhecimento-documentacao/
│       │   ├── SKILL.md
│       │   └── references/
│       │       ├── baseline-git.md
│       │       └── indice-hub.md
│       ├── consultar-documentacao-modulo/
│       │   └── SKILL.md
│       ├── configurar-code-review/
│       │   └── SKILL.md
│       ├── fazer-code-review/
│       │   └── SKILL.md
│       ├── registrar-nova-skill/
│       │   └── SKILL.md
│       ├── squad-orchestrator/
│       │   └── SKILL.md
│       ├── squad-pm/
│       │   ├── SKILL.md
│       │   └── references/
│       │       └── prd-template.md
│       ├── squad-backend/
│       │   ├── SKILL.md
│       │   └── references/
│       │       └── api-contract-template.md
│       ├── squad-product-designer/
│       │   ├── SKILL.md
│       │   ├── references/
│       │   │   └── ux-spec-template.md
│       │   └── scripts/
│       │       └── setup_figma_mcp.sh
│       ├── squad-frontend/
│       │   └── SKILL.md
│       └── squad-qa-cr/
│           ├── SKILL.md
│           └── references/
│               └── qa-checklist.md
└── docs/
    └── tasks/
        └── .gitkeep (handoffs da Squad: docs/tasks/<TASK-ID>/)
```

## Como usar

### Com Antigravity / Claude (Anthropic) / Gemini (Google)

Copie as skills desejadas para a pasta `.agents/skills/` (padrão Antigravity), `.claude/skills/` ou `.gemini/skills/` do seu projeto Flutter:

```bash
cp -r .agents/skills/trabalho-seguro /caminho/do/projeto/.agents/skills/
cp -r .agents/skills/escrever-testes /caminho/do/projeto/.agents/skills/
# ... etc
```

O assistente detecta automaticamente as skills pelo frontmatter YAML do `SKILL.md` e as ativa quando o pedido do usuário casa com os gatilhos da `description`.

### Com outros assistentes

Cada `SKILL.md` é um documento markdown autocontido. Você pode:

1. **Colar como contexto** no início da conversa
2. **Referenciar como arquivo** se o assistente suporta leitura de arquivos
3. **Adaptar o frontmatter** para o formato de skills do seu assistente

### Como usar a Squad

#### 1. Instalação no projeto

Copie as 6 skills da squad, as rules e a pasta de tasks para a raiz do seu projeto (Flutter ou React/Vite):

```bash
PROJETO=/caminho/do/projeto

mkdir -p $PROJETO/.agents/skills $PROJETO/.agents/rules $PROJETO/docs/tasks
cp -r .agents/skills/squad-* $PROJETO/.agents/skills/
cp .agents/rules/architecture-flutter.md .agents/rules/architecture-react.md .agents/rules/design-system.md $PROJETO/.agents/rules/
touch $PROJETO/docs/tasks/.gitkeep
```

> Se o projeto já tem tema ou Design System próprio, ele tem prioridade. O `design-system.md` atua só como complemento. Você pode copiar apenas a rule de arquitetura da sua stack.
>
> **Projeto do zero:** copie para uma pasta vazia (ou só com docs/requisitos). O orquestrador detecta que não há `pubspec.yaml`/`package.json` e conduz a criação do projeto.

#### 2. Iniciando uma task

No chat do assistente, chame o **Maestro** (orquestrador) com o pedido (pode ser só um título, o PM completa o resto com perguntas). Exemplos por tipo:

```text
/squad Criar do zero um app Flutter de controle de gastos pessoais        # NEW_PROJECT
Maestro, implementa a tela de extrato com filtro por período              # FEATURE
/squad Bug: o saldo não atualiza depois de excluir uma transação          # BUGFIX
```

ou em linguagem natural ("Maestro, corrige o bug do saldo"). Maestro **nunca mexe no código nem escreve artefatos dos especialistas por conta própria** — ele gerencia apenas o `00-state.md` e delega cada fase para um subagente dedicado via `invoke_subagent`.

Antes de tudo o orquestrador (Passo 0):

1. Detecta a stack (ou que o repositório está vazio).
2. Confere a branch e avisa se você estiver na `main`/`develop` ou com alterações soltas.
3. **Classifica a task** em `NEW_PROJECT`, `FEATURE` ou `BUGFIX` (pergunta se não estiver claro).

Depois cria `docs/tasks/<TASK-ID>/` (ex: `TASK-001-extrato-filtro` ou `BUG-001-saldo-exclusao`) e o `00-state.md`, que registra tipo da task, stack, branch, fase atual, contador de ciclos QA/Dev e dúvidas abertas.

#### 3. Fluxo por tipo de task

| Etapa | `NEW_PROJECT` | `FEATURE` | `BUGFIX` sem impacto visual | `BUGFIX` com impacto visual |
|-------|---------------|-----------|-----------------------------|-----------------------------|
| PM | PRD + Fundação Técnica | PRD | PRD + Relato e Diagnóstico | PRD + Relato e Diagnóstico |
| Checkpoint 1 | ✅ | ✅ | ✅ (única aprovação antes do código/Backend) | ✅ |
| Backend (`squad-backend`) | Se `Envolve Backend: SIM` | Se `Envolve Backend: SIM` | Se `Envolve Backend: SIM` (triagem Front vs. Back) | Se `Envolve Backend: SIM` (triagem Front vs. Back) |
| Product Designer | Tema base + telas do MVP | Telas da feature | ⏭️ pula | Só o trecho afetado (antes/depois) |
| Checkpoint 2 | ✅ | ✅ | ⏭️ pula | ✅ |
| Frontend | Fundação + implementação | Implementação + testes | Protocolo de correção | Protocolo de correção |
| QA | Gates + checagem da fundação | Gates + regressão | Gates + teste de regressão do bug | Gates + teste de regressão do bug |
| Checkpoint 3 | ✅ | ✅ | ✅ | ✅ |

```mermaid
flowchart TD
    A["Pedido do usuário"] --> P0["Orquestrador: stack, branch e tipo da task"]
    P0 --> PM["squad-pm: inspeciona repo + entrevista"]
    PM --> C1{"CHECKPOINT 1: aprova o PRD?"}
    C1 -- não --> PM
    C1 -- "sim, Envolve Backend: SIM" --> BACKEND["squad-backend: backend/Mockoon/Firebase ou curl (01b-api-contract.md)"]
    C1 -- "sim, sem Backend e BUGFIX sem impacto visual" --> FRONTEND
    C1 -- "sim, sem Backend" --> PD["squad-product-designer: gera 02-ux-spec.md"]
    BACKEND -- "defeito na API externa" --> BAPI["BLOCKED: aguarda backend ou contorno"]
    BACKEND -- "ok, BUGFIX sem impacto visual" --> FRONTEND
    BACKEND -- ok --> PD
    PD --> C2{"CHECKPOINT 2: aprova a UX Spec?"}
    C2 -- não --> PD
    C2 -- "sim, NEW_PROJECT" --> F["squad-frontend: fundação do projeto"]
    F --> FRONTEND
    C2 -- sim --> FRONTEND["squad-frontend: código + testes"]
    FRONTEND --> QA["squad-qa-cr: Gate 1 + Gate 2"]
    QA -- "CHANGES_REQUESTED (até 3 ciclos)" --> FRONTEND
    QA -- "mais de 3 ciclos" --> B["BLOCKED: você decide"]
    QA -- APPROVED --> C3{"CHECKPOINT 3: autoriza commit?"}
    C3 --> DONE["DONE"]
```

| Momento | O que você faz |
|---------|----------------|
| **Entrevista do PM** | Responde às perguntas numeradas (o PM já leu o código, então só pergunta o que não dá pra deduzir). Em projeto novo, decide a fundação (stack, plataformas, arquitetura, estado, rotas, backend, identidade visual). Em bug, informa passos para reproduzir, esperado vs. atual, ambiente e evidências |
| **Checkpoint 1** | Lê o resumo do `01-prd.md` (regras, fora de escopo, critérios de aceite `CA-XX`) e aprova ou pede ajustes. Em projeto novo, aprova a Fundação Técnica. Em bug, aprova o diagnóstico (causa raiz provável) e o plano de correção |
| **Backend & Integração (`squad-backend`)** | Se `Envolve Backend: SIM`, atua conforme o PRD: cria/configura mocks no Mockoon, APIs Node.js, recursos Firebase (priorizando o MCP do Firebase), bancos SQL/NoSQL, cache Redis/Elasticsearch ou valida endpoints em `dev`/`staging` via `curl` (mascarando tokens e PII). Para métodos mutáveis (`POST`/`PUT`/`PATCH`/`DELETE`) em APIs reais ou produção, pede sua confirmação explícita antes de disparar. Se o bug estiver em API externa, trava como `BLOCKED: Defeito na API externa` com a evidência pronta |
| **Checkpoint 2** | Lê o resumo do `02-ux-spec.md` (fluxo, componentes reutilizados/novos, 4 estados de tela, tema base ou antes/depois e, quando houver Figma, link/`node-id` dos frames validados) e aprova ou pede ajustes |
| **Dúvida escalada** | Se UX, Dev ou QA encontrar lacuna, a task fica `BLOCKED: Dúvida para o PM`. O PM te faz a pergunta em linguagem de negócio, atualiza o PRD (com histórico de revisões) e o fluxo retoma de onde parou |
| **Reclassificação** | Se o "bug" for na verdade comportamento nunca especificado, ou a correção exigir redesenho, o PM confirma com você e a task muda de tipo (ex: `BUGFIX` → `FEATURE`) |
| **Checkpoint 3** | Revisa a entrega e o `03-qa-report.md` e autoriza (ou não) o commit. Nada é commitado sem sua permissão |

#### 4. Artefatos gerados por task

```
docs/tasks/TASK-001-extrato-filtro/
├── 00-state.md          # máquina de estados (orchestrator)
├── 01-prd.md            # fonte única da verdade (squad-pm)
├── 01b-api-contract.md  # contrato REST/backend verificado + fixtures sanitizadas (squad-backend; quando Envolve Backend: SIM)
├── 02-ux-spec.md        # blueprint de telas e estados (squad-product-designer; não existe em BUGFIX sem impacto visual)
└── 03-qa-report.md      # veredito APPROVED / CHANGES_REQUESTED (squad-qa-cr)
```

#### Protocolos específicos do Dev

- **Fundação (`NEW_PROJECT`):** scaffold (`flutter create` / `npm create vite`), lint estrito, estrutura de pastas, rotas e DI, tema base, setup de testes com teste de fumaça e `git init` se você autorizar. O padrão sugerido está na seção "Padrão para Projetos do Zero" de cada rule de arquitetura (Flutter: Feature-First + Cubit/Bloc + go_router + get_it + mocktail; React: TS estrito + Tailwind + TanStack Query + Zustand + React Router + Vitest). Qualquer desvio aprovado no PRD prevalece.
- **Correção (`BUGFIX`):** reproduzir → confirmar causa raiz → teste que **falha** → correção mínima → teste passando + suíte verde → checar fluxos de risco. O QA confere que o teste de regressão falharia sem a correção e que o bug não reproduz mais.

Como todo o handoff é em Markdown, você pode **pausar e retomar** a task em outra conversa: basta pedir "retoma a TASK-001 da squad" e o orquestrador lê o `00-state.md` para saber onde parou.

#### 5. Usando um especialista isolado

Cada skill também pode ser chamada sozinha, desde que os artefatos de entrada existam:

- "Gera só o PRD dessa feature" → `squad-pm`
- "Valida o contrato da API / cria mock no Mockoon / modela banco ou Firebase" → `squad-backend` (gera `01b-api-contract.md` com fixtures sanitizadas)
- "Faz a UX Spec da TASK-001" → `squad-product-designer` (exige `01-prd.md`)
- "Roda o QA da TASK-001" → `squad-qa-cr` (exige `01-prd.md` e, quando existir, `02-ux-spec.md`)

#### 6. Pré-requisitos de verificação

O Dev e o QA executam os comandos da stack, então eles precisam funcionar no projeto:

- **Flutter:** `flutter analyze` e `flutter test`
- **React/Vite:** `npx tsc --noEmit`, `npm run lint` e `npm run test` (scripts `lint` e `test` definidos no `package.json`)

Em `NEW_PROJECT` esses comandos são configurados pelo próprio Dev na fase de fundação. Em projetos existentes, se algum script não existir, o Dev sinaliza a dúvida em vez de criar configuração por conta própria.

#### 7. Configuração opcional dos MCPs (Figma e Firebase)

A Squad funciona 100% em Markdown sem nenhum MCP instalado, mas ganha muito mais precisão quando conectada aos MCPs do **Figma** (`squad-product-designer`, `squad-frontend`, `squad-qa-cr`) e do **Firebase** (`squad-backend`):

- **`figma-read` (Modo A — Leitura / Empresarial):** lê protótipos existentes (mesmo com permissão `Can View`) via `figma-developer-mcp`, sem nunca editar o arquivo.
- **`figma-bridge` (Modo B — Criação Bidirecional / Projeto Pessoal):** cria wireframes/frames diretamente no Figma Desktop via `figma-mcp-bridge` (em uma página/seção dedicada à task, validada via screenshot).
- **`firebase-mcp-server`:** permite ao `squad-backend` inspecionar projetos, SDK config e Security Rules diretamente no Firebase.

**Instalação automatizada dos MCPs do Figma (recomendado):**

Execute o script incluído em `squad-product-designer` (ele clona/compila o `figma-mcp-bridge`, faz backup `.bak` do seu `mcp_config.json` e preserva todos os servidores já configurados):

```bash
# Configura figma-read + figma-bridge (solicita seu Figma Personal Access Token de forma oculta)
.agents/skills/squad-product-designer/scripts/setup_figma_mcp.sh

# Ou apenas um dos modos:
.agents/skills/squad-product-designer/scripts/setup_figma_mcp.sh --mode read
.agents/skills/squad-product-designer/scripts/setup_figma_mcp.sh --mode bridge
```

> Ao configurar o `figma-bridge`, o script informa o caminho exato do `manifest.json` para importar no **Figma Desktop** (`Plugins → Development → Import plugin from manifest...`). Depois, reinicie o Antigravity.

**Configuração manual no `~/.gemini/config/mcp_config.json`:**

```json
{
  "mcpServers": {
    "firebase-mcp-server": {
      "command": "npx",
      "args": ["-y", "firebase-tools@latest", "mcp"]
    },
    "figma-read": {
      "command": "npx",
      "args": [
        "-y",
        "figma-developer-mcp",
        "--figma-api-key=<SEU_FIGMA_PERSONAL_ACCESS_TOKEN>",
        "--stdio"
      ]
    },
    "figma-bridge": {
      "command": "node",
      "args": [
        "/caminho/para/tools/figma-mcp-bridge/server/dist/index.js"
      ]
    }
  }
}
```

> **Segurança:** nunca versione seu `mcp_config.json` nem cole tokens reais em arquivos de task (`docs/tasks/`).

### Skills pessoais vs. projeto

- **No projeto**: todos os devs do time usam (salvo no repositório)
- **Pessoal**: só você usa, em qualquer projeto (ex: na sua pasta pessoal de configurações do assistente)

## Dependências

As skills funcionam com qualquer projeto Flutter. As únicas dependências externas são:

| Dependência | Onde é usada | Obrigatória? |
|-------------|-------------|--------------|
| `mocktail` (Dart) | `escrever-testes` | Sim, para testes |
| `Python 3` | Scripts de scaffold e cobertura | Só se usar os scripts |
| `PyYAML` | `scaffold_tests.py` (lê pubspec.yaml) | Só se usar o scaffold |
| `gh` CLI | `abrir-pr`, `revisar-pr` (modo PR) | Só para GitHub |
| `glab` CLI | `abrir-pr`, `revisar-pr` (modo PR) | Só para GitLab |
| Chrome/Edge | `coverage_report.py --png` | Só se quiser PNG |
| Flutter SDK | `squad-frontend`, `squad-qa-cr` (projetos Flutter) | Só para Flutter |
| Node.js + npm | `squad-frontend`, `squad-qa-cr` (projetos React/Vite) | Só para React/Vite |
| `curl` | `squad-backend` (inspeção de endpoints REST) | Só quando `Envolve Backend: SIM` e houver API para testar |
| MCP `figma-read` / `figma-bridge` | `squad-product-designer`, `squad-frontend`, `squad-qa-cr` (protótipos Figma) | Opcional (fallback para Markdown puro) |
| MCP `firebase-mcp-server` | `squad-backend` (projetos Firebase) | Opcional |

## Licença

Distribuído sob a **[Apache License 2.0](LICENSE)** — Copyright © 2026 **Carlos André Couto**.

Você pode usar, copiar e adaptar livremente estas skills, rules e scripts em projetos pessoais ou comerciais, desde que:

1. Mantenha uma cópia da [LICENSE](LICENSE) e os avisos de atribuição do arquivo [NOTICE](NOTICE) nas redistribuições.
2. Indique nos arquivos caso tenha feito modificações em relação ao original.
