# API & Backend Contract — <TASK-ID>: <Título da Tarefa>

- **Status do Contrato:** <VERIFICADO VIA CURL | PARCIALMENTE VERIFICADO | MOCK / NÃO VERIFICADO VIA CURL>
- **Ambiente Testado:** <dev | staging | localhost | Mockoon | N/A>
- **Base URL:** `<https://api-dev.exemplo.com/v1>`
- **Autenticação e Headers Padrão:** `<ex: Authorization: Bearer <TOKEN>, Accept: application/json>`

---

## Endpoint 1 — `<MÉTODO> /caminho/do/recurso`

- **Finalidade:** <o que esta rota faz na feature ou no fluxo do bug>
- **Status da Verificação:** <✅ Verificado via curl | ⚠️ Mock acordado / Mockoon (API indisponível)>

### Requisição Reprodutível (Sanitizada)
```bash
curl -sS -i -X GET "$BASE_URL/caminho/do/recurso?page=1&limit=20" \
  -H "Authorization: Bearer <REDACTED>" \
  -H "Accept: application/json"
```

### Parâmetros e Payload de Envio
| Campo | Local (`path`/`query`/`body`) | Tipo | Obrigatório | Observações / Validações |
| :--- | :--- | :--- | :--- | :--- |
| `page` | `query` | `int` | Não | Default `1` |

### Respostas Observadas

#### Sucesso (`200 OK`) — Fixture Sanitizada para Testes
```json
{
  "data": [
    {
      "id": "txn_001",
      "amount": 150.0,
      "description": "Exemplo sanitizado",
      "notes": null,
      "created_at": "2026-01-15T14:30:00Z"
    }
  ],
  "meta": {
    "page": 1,
    "has_next": false
  }
}
```

#### Caso Vazio (`200 OK` / `204 No Content`)
```json
{
  "data": [],
  "meta": {
    "page": 1,
    "has_next": false
  }
}
```

#### Erros (`4xx` / `5xx`) — Fixture Sanitizada para Testes
- **Códigos mapeados:** `400` (validação), `401` (token expirado), `404` (não encontrado), `422` (regra de negócio), `500` (erro interno).
```json
{
  "error": {
    "code": "INVALID_PERIOD",
    "message": "O período informado é inválido."
  }
}
```

### Notas de Parsing e Armadilhas de Tipagem (Leitura Obrigatória para `squad-frontend`)
- **Campos Nullable / Opcionais:** `<ex: notes pode vir null ou não vir no JSON>`
- **Coerção Numérica:** `<ex: amount pode vir 150 (int) ou 150.50 (double) -> fazer (json['amount'] as num).toDouble() no Dart>`
- **Datas e Enums:** `<ex: created_at em UTC ISO-8601; tratar enum desconhecido com fallback seguro>`

---

<!-- Manter somente em BUGFIX -->
## Diagnóstico de Triagem Front vs. Back (BUGFIX)
- **Origem do Defeito:** `<APP (Cliente) | API EXTERNA (Backend)>`
- **Evidência:** <explicação objetiva cruzando a resposta real do curl com o comportamento atual do app>

<!-- Seções opcionais: manter quando houver criação/modelagem de backend, banco, cache/busca, Firebase ou Mockoon -->
## Arquitetura Backend, Dados & Infraestrutura (Quando Aplicável)
- **Stack / Runtime:** `<Node.js (TypeScript) | Firebase Cloud Functions | N/A>`
- **Banco de Dados (SQL / NoSQL):** `<tabelas/migrations/índices PostgreSQL/MySQL ou coleções/subcoleções/regras Firestore/MongoDB>`
- **Cache & Busca:** `<chaves/TTL/invalidação Redis; índices/mappings/queries Elasticsearch | N/A>`
- **Firebase & Security Rules (via MCP):** `<projeto, recursos validados, regras aplicadas>`

## Ambiente Mockoon (Quando Aplicável)
- **Arquivo de Environment:** `<caminho/do/mockoon-env.json>`
- **Porta / Base URL Local:** `<http://localhost:3000>`
- **Cenários Configurados:** `<sucesso, lista vazia, erros 4xx/5xx, latência simulada>`
