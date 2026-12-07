# PRD — <TASK-ID>: <Título da Tarefa>

- **Tipo da Task:** <NEW_PROJECT | FEATURE | BUGFIX>
- **Impacto Visual (BUGFIX):** <SIM | NÃO | N/A>
- **Envolve Backend:** <SIM | NÃO>
- **Modo Figma:** <LEITURA | CRIAÇÃO | N/A>
- **Referência Figma:** <URL / node-id | Criar página/seção via figma-bridge | N/A>

## 1. Contexto Técnico do Repositório
- **Stack:** <Flutter | React + Vite>
- **Módulos / Arquivos Relacionados:** <listar caminhos relevantes encontrados no repo | N/A em NEW_PROJECT>
- **Dependências / Integrações:** <APIs Node.js, endpoints REST envolvidos, ambiente de teste, Mockoon, Firebase (Auth/Firestore/Functions/Storage), bancos SQL/NoSQL, Redis/Elasticsearch, estado local, etc.>

## 2. Objetivo e Descrição
<Descrição clara do problema a resolver e do valor entregue ao usuário>

## 3. Regras de Negócio
1. <Regra clara e verificável>
2. <Regra clara e verificável>

## 4. Fora de Escopo (Não fazer nesta task)
- <Item excluído explicitamente para evitar scope creep>

<!-- Seção condicional: manter somente em NEW_PROJECT -->
## 5. Fundação Técnica (NEW_PROJECT)
- **Plataformas-alvo:** <Android | iOS | Web | Desktop>
- **Arquitetura e Estrutura de Pastas:** <ex: Feature-First com camadas data/domain/presentation>
- **Gerência de Estado:** <ex: Bloc/Cubit | Zustand + TanStack Query>
- **Navegação / Rotas:** <ex: go_router | React Router>
- **Backend / APIs / Autenticação:** <serviços, base URL, provedor de auth>
- **Persistência Local:** <ex: shared_preferences, Hive, localStorage | N/A>
- **Identidade Visual:** <cores da marca e tipografia | padrão de .agents/rules/design-system.md>
- **Dependências Aprovadas:** <lista de pacotes/libs autorizados nesta fundação>
- **Qualidade e Testes:** <lints, ferramentas de teste, CI se aplicável>
- **Desvios do Padrão das Rules:** <nenhum | justificar cada desvio>

<!-- Seção condicional: manter somente em BUGFIX -->
## 5. Relato e Diagnóstico do Bug (BUGFIX)
- **Passos para Reproduzir:**
  1. <passo>
  2. <passo>
- **Comportamento Esperado:** <o que deveria acontecer>
- **Comportamento Atual:** <o que acontece hoje>
- **Ambiente:** <versão do app, plataforma, dispositivo/navegador, conta>
- **Frequência e Gravidade:** <sempre | intermitente> / <crítica | alta | média | baixa>
- **Evidências:** <logs, stack trace, prints, vídeos>
- **Hipótese de Causa Raiz:** <descrição + `caminho/arquivo.ext:linha` suspeitos>
- **Plano de Correção:** <abordagem com a menor mudança suficiente>
- **Risco de Regressão:** <fluxos que compartilham o código afetado>

## 6. Critérios de Aceite (Testáveis)
- [ ] **CA-01:** Dado [contexto], quando [ação], então [resultado esperado].
- [ ] **CA-02:** Dado [contexto de erro/exceção], quando [ação], então [comportamento esperado].
- [ ] **CA-03:** ...
<!-- BUGFIX: obrigatório incluir -->
<!-- - [ ] **CA-XX (Não reprodução):** Dado [passos para reproduzir], quando [ação], então o bug não ocorre e [comportamento esperado]. -->
<!-- - [ ] **CA-XX (Não regressão):** Dado [fluxos de risco listados], quando [ação], então continuam funcionando como antes. -->
<!-- NEW_PROJECT: incluir critério de fundação -->
<!-- - [ ] **CA-XX (Fundação):** Dado o projeto recém-criado, quando executar analyze/lint e testes, então todos passam sem erros. -->

## 7. Histórico de Revisões
| Data | Origem | Alteração |
| :--- | :--- | :--- |
| YYYY-MM-DD | Inicial | Criação do PRD após alinhamento com stakeholder |
