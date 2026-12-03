# Regras de Arquitetura — React + Vite + TypeScript

Estas regras aplicam-se automaticamente a qualquer projeto web que contenha `package.json` com React e Vite.

## 1. Descoberta e Consistência
- Inspecione `package.json`, `tsconfig.json` e `src/` antes de codar para seguir a estrutura de pastas, gerência de estado (Zustand, Context, Redux, TanStack Query) e estilização (Tailwind CSS, CSS Modules, Styled Components) já adotadas.
- Nunca adicione novas dependências externas sem justificativa registrada no `01-prd.md`.
- Em projetos do zero (sem `src/` estruturado), não há estrutura a respeitar: siga a seção **5. Padrão para Projetos do Zero** e as decisões da **Fundação Técnica** do `01-prd.md`.

## 2. Organização e Código Limpo
- Use TypeScript estrito: proibido o uso de `any`. Tipar explicitamente props, retornos de API e estados. Quando existir contrato verificado em `01b-api-contract.md`, defina os tipos/DTOs e mocks de teste exatamente conforme o payload real sanitizado, sem inventar campos.
- Use exclusivamente componentes funcionais com separação clara entre **UI** e **lógica** (extraia regras complexas e chamadas de API para custom hooks `use*`).
- Mantenha componentes enxutos, focados em responsabilidade única e sem efeitos colaterais desnecessários dentro de `useEffect`.
- Trate explicitamente todos os estados assíncronos: **Loading** (skeleton/spinner), **Empty**, **Error** (com fallback/retry) e **Success**.

## 3. UI, Acessibilidade e Responsividade
- Garanta semântica HTML correta (`<button>`, `<nav>`, `<main>`, `<label>`), contraste adequado e atributos `aria-*` onde necessário.
- Toda interface deve ser responsiva (mobile-first e desktop) e consumir os tokens de design do projeto ou de `.agents/rules/design-system.md`.

## 4. Testes Obrigatórios
- **Testes Unitários:** Para funções utilitárias, hooks customizados e regras de negócio (Vitest / Jest).
- **Testes de Componente:** Para novas telas e fluxos críticos (Testing Library), validando renderização, estados e interações do usuário.
- **Correção de Bugs:** Toda correção exige um teste de regressão que reproduz o bug, falha antes da correção e passa depois.
- O código só está pronto quando `npx tsc --noEmit`, o linter (`npm run lint`) e a suíte de testes (`npm run test`) passarem sem erros.

## 5. Padrão para Projetos do Zero
Padrão recomendado quando o projeto está sendo criado agora. O PM propõe este padrão na Fundação Técnica do `01-prd.md`; qualquer desvio aprovado pelo usuário prevalece.
- **Criação:** `npm create vite@latest <nome-app> -- --template react-ts`.
- **TypeScript:** `strict: true` no `tsconfig.json` e alias de import (ex: `@/`).
- **Estrutura:** `src/app/` (providers, rotas), `src/features/<feature>/{components,hooks,api,types}`, `src/shared/{components,hooks,lib,styles}`.
- **Estilização:** Tailwind CSS com os tokens do `02-ux-spec.md` (Tema Base) e de `.agents/rules/design-system.md` configurados no tema.
- **Estado:** TanStack Query para estado de servidor; Zustand para estado global de cliente (Context apenas para casos simples).
- **Navegação:** React Router.
- **Qualidade:** ESLint (com regras de React Hooks e TypeScript) + Prettier; scripts `lint`, `test` e `build` no `package.json`.
- **Testes:** Vitest + Testing Library (`@testing-library/react`, `@testing-library/user-event`) com ambiente `jsdom`.
