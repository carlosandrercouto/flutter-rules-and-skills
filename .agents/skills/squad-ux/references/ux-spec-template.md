# UX/UI Spec — <TASK-ID>: <Título>

- **Tipo da Task:** <NEW_PROJECT | FEATURE | BUGFIX>
- **Modo Figma:** <LEITURA | CRIAÇÃO | N/A>

<!-- Seção condicional: manter quando Modo Figma for LEITURA ou CRIAÇÃO -->
## Referência Figma
- **Link / File Key:** `<URL do Figma ou fileKey>`
- **Página / Seção:** `<nome da página/seção inspecionada ou criada para a TASK-ID>`
- **Node IDs por Tela / Estado:**
  - `<Tela Principal (Success)>`: `<node-id>`
  - `<Modal / Fluxo Secundário>`: `<node-id>`
- **Assets / Ícones:** <listar o que reutilizar do projeto vs. o que exportar via `download_figma_images`>
- **Estados Ausentes no Figma (cobertos nesta spec):** <ex: Loading, Empty e Error especificados abaixo conforme design-system.md>

<!-- Seção condicional: manter somente em NEW_PROJECT -->
## 0. Tema Base (NEW_PROJECT)
- **Paleta Semântica:** `primary`, `onPrimary`, `surface`, `surfaceVariant`, `textPrimary`, `textSecondary`, `success`, `warning`, `error`, `info` <valores claro/escuro>
- **Tipografia:** <família(s) e escala: Display/Title, Section Header, Body, Caption/Label>
- **Espaçamentos e Raios:** <confirmar tokens do design-system.md ou ajustes>
- **Componentes Fundacionais:** <Botão primário/secundário, Input, Card, Skeleton, EmptyState, ErrorState, Snackbar/Toast>

<!-- Seção condicional: manter somente em BUGFIX com Impacto Visual SIM -->
## 0. Antes / Depois (BUGFIX)
- **Antes (com bug):** <descrição ou print do comportamento visual atual>
- **Depois (esperado):** <descrição do comportamento visual correto>
- **Limite do ajuste:** <o que NÃO deve ser alterado na tela>

## 1. Fluxo de Navegação
- **Entrada:** <De onde o usuário vem>
- **Saídas / Ações:** <Para onde vai ao concluir ou cancelar>

## 2. Arquitetura da Tela e Hierarquia de Componentes
- **Header / AppBar:** <título, ações, estilo sólido ou translúcido>
- **Corpo Principal:** <estrutura de seções, cards, listas, formulários>
- **Rodapé / CTA Principal:** <botão fixo ou flutuante>

### Reuso vs. Novos Componentes
- **Reutilizar do projeto:** `<NomeDoComponenteExistente>` (`caminho/arquivo`) <N/A em NEW_PROJECT>
- **Criar novos:** `<NomeDoNovoComponente>` — <responsabilidade>

## 3. Estados da Tela (Obrigatórios)
- **Loading:** <ex: Skeleton espelhando os cards da lista | N/A (BUGFIX fora do escopo)>
- **Empty:** <ícone/ilustração + título + subtítulo + botão de ação | N/A>
- **Error:** <mensagem amigável + botão "Tentar novamente" | N/A>
- **Success:** <layout principal preenchido e interativo | N/A>

## 4. Tokens Visuais e Estilo
- **Superfícies e Elevação:** <uso de surface, cards, blur/Liquid Glass se aplicável>
- **Espaçamento:** <padding de tela, gap entre elementos seguindo grid 4pt/8pt>
- **Tipografia e Cores Semânticas:** <referências ao tema do projeto>

## 5. Micro-interações e Responsividade
- **Feedbacks:** <loading inline no botão, snackbar de sucesso/erro, validação em tempo real>
- **Adaptação Mobile/Desktop:** <comportamento em telas menores e maiores>
