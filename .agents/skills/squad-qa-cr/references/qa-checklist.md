# QA & Code Review Report — <TASK-ID>

- **Tipo da Task:** <NEW_PROJECT | FEATURE | BUGFIX>
- **Ciclo:** <1 | 2 | 3>
- **Veredito:** **[APPROVED | CHANGES_REQUESTED]**

## Gate 1 — Análise Estática e Code Review
- [ ] Linter / Analyzer (`flutter analyze` ou `eslint` + `tsc`) sem erros.
- [ ] Aderência às `.agents/rules/` da stack e do Design System (sem cores/fontes/espaçamentos hardcoded copiados crus do Figma).
- [ ] Aderência visual à seção **Referência Figma** do `02-ux-spec.md` `<ou N/A se sem Figma>`.
- [ ] Código limpo, tipagem estrita e tratamento de exceções adequado.
- [ ] Fidelidade ao `01b-api-contract.md` (models/`fromJson`/tipos, campos nulos, erros HTTP, Mockoon/infra backend quando aplicável e fixtures sanitizadas) `<ou N/A se sem Backend>`.
- [ ] Cobertura de testes unitários e de widget/componente satisfatória.

## Gate 2 — Validação Funcional (Critérios de Aceite)
| Critério | Status | Evidência (Teste / Tela / Execução) |
| :--- | :--- | :--- |
| CA-01 | ✅ / ❌ | <ex: teste widget_test.dart passou / validado no browser> |
| CA-02 | ✅ / ❌ | <evidência> |

### Estados de Tela (UX Spec)
- [ ] Loading <ou N/A>
- [ ] Empty <ou N/A>
- [ ] Error (com retry) <ou N/A>
- [ ] Success <ou N/A>

<!-- Manter somente a seção do tipo da task -->
## Verificações Específicas — NEW_PROJECT
- [ ] Fundação corresponde à seção Fundação Técnica aprovada no PRD.
- [ ] Lint estrito configurado e scripts `lint`/`test` disponíveis.
- [ ] Tema base implementado com tokens (sem valores hardcoded).
- [ ] Nenhuma dependência fora da lista aprovada.
- [ ] App compila e inicia na plataforma principal; teste de fumaça passa.

## Verificações Específicas — FEATURE
- [ ] Segue o padrão do módulo de referência do repositório.
- [ ] Sem alterações fora do escopo.
- [ ] Suíte pré-existente 100% verde (sem regressão).

## Verificações Específicas — BUGFIX
- [ ] Causa raiz registrada: `<caminho/arquivo.ext:linha>` — <explicação>.
- [ ] Correção mínima, atuando na causa raiz e restrita ao escopo.
- [ ] Teste de regressão `<caminho/do/teste>` falha sem a correção e passa com ela.
- [ ] Passos para Reproduzir do PRD executados: bug não ocorre mais.
- [ ] Fluxos de Risco de Regressão validados.

## Apontamentos (Preencher se CHANGES_REQUESTED)
1. **[Severidade: Alta/Média]** `caminho/do/arquivo.ext:linha` — <Descrição objetiva do problema e do que deve ser corrigido>.
