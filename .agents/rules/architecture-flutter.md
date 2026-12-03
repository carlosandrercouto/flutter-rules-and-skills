# Regras de Arquitetura — Flutter & Dart

Estas regras aplicam-se automaticamente a qualquer projeto que contenha `pubspec.yaml` com dependência do SDK Flutter.

## 1. Descoberta e Consistência
- Antes de criar novos arquivos, inspecione `pubspec.yaml` e a pasta `lib/` para respeitar a arquitetura já adotada (Clean Architecture, MVVM, Feature-First ou Modular).
- Respeite a gerência de estado já presente no projeto (ex: Riverpod, Bloc/Cubit, Provider, ChangeNotifier). Nunca introduza uma nova biblioteca de estado sem aprovação explícita no `01-prd.md`.
- Em projetos do zero (sem `lib/` estruturado), não há arquitetura a respeitar: siga a seção **5. Padrão para Projetos do Zero** e as decisões da **Fundação Técnica** do `01-prd.md`.

## 2. Organização e Código Limpo
- Separe rigorosamente **UI (Widgets)**, **Estado/Apresentação (Controllers/Blocs/Notifiers)**, **Domínio/Regras de Negócio** e **Dados (Repositories/DataSources)**.
- Quebre widgets grandes em widgets privados ou reutilizáveis menores (`StatelessWidget` preferencialmente) em vez de métodos auxiliares que retornam `Widget`.
- Use `const` sempre que possível para otimizar rebuilds.
- Null-safety estrito: evite o operador `!` (bang) em dados externos ou assíncronos.
- Trate explicitamente todos os erros de rede, cache e parsing usando tipos seguros (`Result`, `Either` ou exceções tipadas).
- Quando existir contrato verificado em `01b-api-contract.md`, implemente models/`fromJson` respeitando estritamente as chaves reais, anulabilidade e coerções numéricas (`(json['x'] as num).toDouble()`), sem inventar campos, e use as fixtures sanitizadas nos testes unitários.

## 3. UI e Design System
- Nunca use cores, fontes ou espaçamentos hardcoded (`Color(0xFF...)`) diretamente nas telas. Consuma `Theme.of(context)` e os tokens definidos no projeto ou em `.agents/rules/design-system.md`.
- Toda tela assíncrona deve tratar os 4 estados obrigatórios: **Loading**, **Empty**, **Error** (com ação de retry) e **Success**.

## 4. Testes Obrigatórios
- **Testes Unitários:** Obrigatórios para regras de negócio, controllers/blocs/notifiers, mappers e repositories (usando mocks para dependências externas).
- **Testes de Widget:** Obrigatórios para toda nova tela ou componente crítico, validando renderização dos estados (Loading, Empty, Error, Success) e interações de usuário (toques, formulários, navegação).
- **Correção de Bugs:** Toda correção exige um teste de regressão que reproduz o bug, falha antes da correção e passa depois.
- O código só está pronto quando `flutter analyze` retornar zero erros/warnings e `flutter test` passar 100%.

## 5. Padrão para Projetos do Zero
Padrão recomendado quando o projeto está sendo criado agora. O PM propõe este padrão na Fundação Técnica do `01-prd.md`; qualquer desvio aprovado pelo usuário prevalece.
- **Criação:** `flutter create --org <org> --platforms <plataformas aprovadas> <nome_app>`.
- **Arquitetura:** Feature-First com camadas por feature: `lib/core/` (tema, rotas, DI, erros, utils) e `lib/features/<feature>/{data,domain,presentation}`.
- **Gerência de Estado:** `flutter_bloc` (Cubit por padrão; Bloc quando houver eventos complexos).
- **Navegação:** `go_router`.
- **Injeção de Dependência:** `get_it` (opcionalmente com `injectable`).
- **Erros:** tipo `Result`/`Either` ou exceções tipadas mapeadas para `Failure` na camada de domínio.
- **Qualidade:** `flutter_lints` (ou `very_good_analysis`) no `analysis_options.yaml`, sem warnings.
- **Testes:** `flutter_test`, `mocktail` e `bloc_test`; espelhar a estrutura de `lib/` em `test/`.
- **Tema:** `ThemeData` com Material 3 construído a partir dos tokens do `02-ux-spec.md` (Tema Base) e de `.agents/rules/design-system.md`.
