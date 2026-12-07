#!/usr/bin/env bash
set -euo pipefail

# Configura os servidores MCP do Figma (figma-read e/ou figma-bridge) no Antigravity.
# Preserva todos os servidores MCP ja existentes no mcp_config.json (gera backup .bak).

MODE="both"
TOOLS_DIR="$HOME/Development/tools"
CONFIG_PATH="$HOME/.gemini/config/mcp_config.json"
FIGMA_TOKEN="${FIGMA_API_KEY:-}"
BRIDGE_REPO_URL="https://github.com/gethopp/figma-mcp-bridge.git"

usage() {
  cat <<'EOF'
Uso: setup_figma_mcp.sh [opcoes]

Configura automaticamente os MCPs do Figma no mcp_config.json do Antigravity:
  - figma-read   (figma-developer-mcp — Modo A: Leitura / Empresarial, arquivos Can View)
  - figma-bridge (figma-mcp-bridge    — Modo B: Criacao Bidirecional no Figma Desktop)

Opcoes:
  --mode <both|read|bridge>   Quais MCPs configurar (padrao: both)
  --tools-dir <caminho>       Pasta para clonar figma-mcp-bridge (padrao: ~/Development/tools)
  --config <caminho>          Caminho do mcp_config.json (padrao: ~/.gemini/config/mcp_config.json)
  --token <token>             Personal Access Token do Figma (ou defina env FIGMA_API_KEY)
  -h, --help                  Exibe esta ajuda

Exemplos:
  ./setup_figma_mcp.sh
  ./setup_figma_mcp.sh --mode read
  FIGMA_API_KEY=figd_xxx ./setup_figma_mcp.sh --mode both
EOF
}

while [[ $# -gt 0 ]]; do
  case "$1" in
    --mode)
      MODE="${2:-}"
      shift 2
      ;;
    --tools-dir)
      TOOLS_DIR="${2:-}"
      shift 2
      ;;
    --config)
      CONFIG_PATH="${2:-}"
      shift 2
      ;;
    --token)
      FIGMA_TOKEN="${2:-}"
      shift 2
      ;;
    -h|--help)
      usage
      exit 0
      ;;
    *)
      echo "Erro: opcao desconhecida '$1'. Use --help para ver as opcoes." >&2
      exit 1
      ;;
  esac
done

if [[ "$MODE" != "both" && "$MODE" != "read" && "$MODE" != "bridge" ]]; then
  echo "Erro: --mode deve ser 'both', 'read' ou 'bridge'." >&2
  exit 1
fi

require_cmd() {
  if ! command -v "$1" >/dev/null 2>&1; then
    echo "Erro: comando obrigatorio '$1' nao encontrado no PATH." >&2
    exit 1
  fi
}

require_cmd python3

NPX_BIN=""
NODE_BIN=""
if [[ "$MODE" == "both" || "$MODE" == "read" ]]; then
  require_cmd npx
  NPX_BIN="$(command -v npx)"
fi

if [[ "$MODE" == "both" || "$MODE" == "bridge" ]]; then
  require_cmd git
  require_cmd node
  require_cmd npm
  NODE_BIN="$(command -v node)"
fi

# 1. Token do Figma (somente para figma-read)
if [[ "$MODE" == "both" || "$MODE" == "read" ]]; then
  if [[ -z "$FIGMA_TOKEN" ]]; then
    read -rsp "Informe seu Figma Personal Access Token (figd_...): " FIGMA_TOKEN
    echo ""
  fi
  if [[ -z "$FIGMA_TOKEN" ]]; then
    echo "Erro: token do Figma obrigatorio para configurar 'figma-read'." >&2
    exit 1
  fi
fi

# 2. Clonar e compilar figma-mcp-bridge (somente para figma-bridge)
BRIDGE_DIR="$TOOLS_DIR/figma-mcp-bridge"
BRIDGE_ENTRY=""
BRIDGE_MANIFEST=""

if [[ "$MODE" == "both" || "$MODE" == "bridge" ]]; then
  echo "==> Preparando figma-mcp-bridge em $BRIDGE_DIR"
  mkdir -p "$TOOLS_DIR"
  if [[ -d "$BRIDGE_DIR/.git" ]]; then
    git -C "$BRIDGE_DIR" pull --ff-only
  else
    git clone "$BRIDGE_REPO_URL" "$BRIDGE_DIR"
  fi

  echo "==> Instalando dependencias e compilando figma-mcp-bridge"
  (
    cd "$BRIDGE_DIR"
    npm install
    npm run build
  )

  for candidate in \
    "$BRIDGE_DIR/server/dist/index.js" \
    "$BRIDGE_DIR/dist/index.js" \
    "$BRIDGE_DIR/build/index.js"; do
    if [[ -f "$candidate" ]]; then
      BRIDGE_ENTRY="$candidate"
      break
    fi
  done

  if [[ -z "$BRIDGE_ENTRY" ]]; then
    BRIDGE_ENTRY="$(find "$BRIDGE_DIR" -maxdepth 4 -type f -name "index.js" -path "*/dist/*" | head -n 1 || true)"
  fi

  if [[ -z "$BRIDGE_ENTRY" ]]; then
    echo "Erro: nao foi possivel localizar o arquivo compilado index.js em $BRIDGE_DIR." >&2
    exit 1
  fi

  for candidate in \
    "$BRIDGE_DIR/plugin/manifest.json" \
    "$BRIDGE_DIR/manifest.json"; do
    if [[ -f "$candidate" ]]; then
      BRIDGE_MANIFEST="$candidate"
      break
    fi
  done

  if [[ -z "$BRIDGE_MANIFEST" ]]; then
    BRIDGE_MANIFEST="$(find "$BRIDGE_DIR" -maxdepth 4 -type f -name "manifest.json" | head -n 1 || true)"
  fi
fi

# 3. Atualizar mcp_config.json preservando servidores existentes
echo "==> Atualizando $CONFIG_PATH"
mkdir -p "$(dirname "$CONFIG_PATH")"

if [[ -f "$CONFIG_PATH" ]]; then
  cp "$CONFIG_PATH" "${CONFIG_PATH}.bak"
  echo "    Backup criado em ${CONFIG_PATH}.bak"
fi

DEFAULT_PATH="/opt/homebrew/bin:/usr/local/bin:/usr/bin:/bin:/usr/sbin:/sbin"

MCP_CONFIG_PATH="$CONFIG_PATH" \
MCP_MODE="$MODE" \
MCP_NPX_BIN="$NPX_BIN" \
MCP_NODE_BIN="$NODE_BIN" \
MCP_FIGMA_TOKEN="$FIGMA_TOKEN" \
MCP_BRIDGE_ENTRY="$BRIDGE_ENTRY" \
MCP_DEFAULT_PATH="$DEFAULT_PATH" \
python3 - <<'PY'
import json
import os
from pathlib import Path

config_path = Path(os.environ["MCP_CONFIG_PATH"])
mode = os.environ["MCP_MODE"]
npx_bin = os.environ["MCP_NPX_BIN"]
node_bin = os.environ["MCP_NODE_BIN"]
figma_token = os.environ["MCP_FIGMA_TOKEN"]
bridge_entry = os.environ["MCP_BRIDGE_ENTRY"]
default_path = os.environ["MCP_DEFAULT_PATH"]

if config_path.exists() and config_path.read_text(encoding="utf-8").strip():
    data = json.loads(config_path.read_text(encoding="utf-8"))
else:
    data = {}

servers = data.setdefault("mcpServers", {})

if mode in ("both", "read"):
    servers["figma-read"] = {
        "$typeName": "exa.cascade_plugins_pb.CascadePluginCommandTemplate",
        "command": npx_bin,
        "args": [
            "-y",
            "figma-developer-mcp",
            f"--figma-api-key={figma_token}",
            "--stdio",
        ],
        "env": {
            "PATH": default_path,
        },
    }

if mode in ("both", "bridge"):
    servers["figma-bridge"] = {
        "$typeName": "exa.cascade_plugins_pb.CascadePluginCommandTemplate",
        "command": node_bin,
        "args": [bridge_entry],
        "env": {
            "PATH": default_path,
        },
    }

config_path.write_text(json.dumps(data, indent=2) + "\n", encoding="utf-8")
PY

echo ""
echo "Configuracao concluida com sucesso!"
if [[ "$MODE" == "both" || "$MODE" == "read" ]]; then
  echo "  - figma-read configurado em $CONFIG_PATH (token ocultado)"
fi
if [[ "$MODE" == "both" || "$MODE" == "bridge" ]]; then
  echo "  - figma-bridge configurado apontando para: $BRIDGE_ENTRY"
  if [[ -n "$BRIDGE_MANIFEST" ]]; then
    echo ""
    echo "Proximo passo no Figma Desktop (para o Modo B / figma-bridge):"
    echo "  1. Abra o Figma Desktop"
    echo "  2. Va em Plugins -> Development -> Import plugin from manifest..."
    echo "  3. Selecione: $BRIDGE_MANIFEST"
    echo "  4. Execute o plugin no arquivo desejado antes de acionar o squad-product-designer no Modo B"
  fi
fi
echo ""
echo "Reinicie o Antigravity para carregar os servidores MCP atualizados."
