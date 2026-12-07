#!/usr/bin/env bash
# Qwen Code against local Qwen4-35B-A3B (:8009).
# Flash-Next stays desktop/launch.sh (:8008). halogen stays launch-halogen.sh.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  # shellcheck disable=SC1091
  . "$NVM_DIR/nvm.sh"
  nvm use 22 >/dev/null 2>&1 || true
fi
export OPENAI_BASE_URL="${OPENAI_BASE_URL:-http://127.0.0.1:8009/v1}"
export OPENAI_API_KEY="${OPENAI_API_KEY:-local}"
export OPENAI_MODEL="${OPENAI_MODEL:-qwen4-35b-a3b}"
export QWEN_MODEL="${QWEN_MODEL:-qwen4-35b-a3b}"
cd "${QWEN_CODE_CWD:-/ML_AI}"
if [[ ! -f "$ROOT/dist/cli.js" ]]; then
  echo "Qwen Code is not built. From $ROOT run: npm install && npm run build" >&2
  exit 1
fi
if ! curl -sf --max-time 3 "${OPENAI_BASE_URL}/models" >/dev/null; then
  echo "Qwen4-35B is not answering at ${OPENAI_BASE_URL}." >&2
  echo "Start it first: /AI/claude-code/qwen4/server/serve-qwen4-35b.sh" >&2
  exit 1
fi
# --model beats settings.model.name, which on this machine is another local model.
exec node "$ROOT/scripts/cli-entry.js" --model "$OPENAI_MODEL" "$@"
