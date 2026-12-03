# Diretrizes de Design System (Mobile & Web)

Este documento define o padrão visual base da Squad. Caso o projeto já possua um tema ou Design System configurado, **o tema existente tem prioridade** e estas diretrizes atuam como complemento.

## 1. Filosofia Visual e Referências
- **Referências de mercado:** Clareza financeira e hierarquia limpa (**Nubank**, **Mobills**), foco em ação imediata e fluidez (**Uber**).
- **Linguagem visual:** Coesão entre **Material Design 3** (Android/Web) e **Apple Liquid Glass** (iOS/elementos flutuantes).
  - **Regra de coesão:** Nunca misture estilos conflitantes na mesma tela. Use superfícies sólidas limpas para leitura densa e reserve efeitos translúcidos (*glassmorphism*/blur sutil) apenas para superfícies flutuantes (barras de navegação, modais, overlays e headers sobre conteúdo).

## 2. Tokens Base
- **Grid de Espaçamento:** Base 4pt/8pt (`4`, `8`, `12`, `16`, `24`, `32`, `48`).
- **Raios de Borda (Border Radius):**
  - Inputs e botões padrão: `12px`
  - Cards e containers: `16px` a `20px`
  - Bottom Sheets / Modais: `24px` (topo)
  - Pills / Chips / Botões de destaque: `999px` (full rounded)
- **Tipografia:** Hierarquia clara em 4 níveis (Display/Title, Section Header, Body, Caption/Label). Evite usar mais de 2 pesos por bloco visual.
- **Cores Semânticas:**
  - `primary` / `onPrimary` (ação principal)
  - `surface` / `surfaceVariant` (fundos e cards)
  - `textPrimary` / `textSecondary` (contraste mínimo WCAG AA 4.5:1)
  - `success`, `warning`, `error`, `info`

## 3. Padrões de Experiência (UX)
- **Feedback imediato:** Toda ação do usuário precisa de resposta visual (estado de loading no botão, toast/snackbar, transição suave).
- **Estados obrigatórios:** Toda tela que depende de dados deve especificar visualmente **Loading** (preferir Skeleton a spinner genérico), **Empty** (ilustração/ícone + mensagem clara + CTA), **Error** (mensagem amigável + botão tentar novamente) e **Success**.
- **Alvos de toque:** Mínimo de `48x48px` em mobile para qualquer elemento clicável.
