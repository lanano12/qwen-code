#!/usr/bin/env bash
# Qwen Code against DashScope Qwen4-Max (closed API, strongest Qwen4 coder).
# Override OPENAI_BASE_URL for Token Plan or another region.
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
export NVM_DIR="${NVM_DIR:-$HOME/.nvm}"
if [[ -s "$NVM_DIR/nvm.sh" ]]; then
  # shellcheck disable=SC1091
  . "$NVM_DIR/nvm.sh"
  nvm use 22 >/dev/null 2>&1 || true
fi
export OPENAI_BASE_URL="${OPENAI_BASE_URL:-https://coding.dashscope.aliyuncs.com/v1}"
export OPENAI_MODEL="${OPENAI_MODEL:-qwen4-max}"
export QWEN_MODEL="${QWEN_MODEL:-qwen4-max}"
if [[ -z "${OPENAI_API_KEY:-}${DASHSCOPE_API_KEY:-}${BAILIAN_CODING_PLAN_API_KEY:-}" ]]; then
  echo "Set OPENAI_API_KEY (or DASHSCOPE_API_KEY / BAILIAN_CODING_PLAN_API_KEY) for Qwen4-Max." >&2
  exit 1
fi
export OPENAI_API_KEY="${OPENAI_API_KEY:-${DASHSCOPE_API_KEY:-${BAILIAN_CODING_PLAN_API_KEY}}}"
cd "${QWEN_CODE_CWD:-/ML_AI}"
if [[ ! -f "$ROOT/dist/cli.js" ]]; then
  echo "Qwen Code is not built. From $ROOT run: npm install && npm run build" >&2
  exit 1
fi
exec node "$ROOT/scripts/cli-entry.js" "$@"
