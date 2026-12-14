#!/usr/bin/env bash
# mini-run — jalankan mini-swe-agent sebagai subagent headless di WSL.
# Pemakaian: mini-run.sh <workdir> "<task>" [model-alias]
#   model-alias default: coding (lihat /v1/models di 9Router)
# Kredensial: ROUTERKU_API_KEY diturunkan dari Windows via WSLENV (per proses,
# tanpa salinan di disk WSL). Jalankan dari Windows dengan WSLENV=ROUTERKU_API_KEY/u.
# Catatan: mini berjalan di shell WSL biasa (punya akses /mnt/c) — gunakan untuk
# repo kepercayaan. Kode tak dikenal tetap harus lewat mcp__golden__sandbox_run.
set -euo pipefail
DIR=${1:?workdir}
TASK=${2:?task}
MODEL=${3:-coding}

cd "$DIR"
export PATH="$HOME/.local/bin:$PATH"
: "${ROUTERKU_API_KEY:?ROUTERKU_API_KEY tidak ada — panggil lewat wsl.exe dengan WSLENV=ROUTERKU_API_KEY/u}"
export OPENAI_API_KEY="$ROUTERKU_API_KEY"
export OPENAI_API_BASE="${OPENAI_API_BASE:-http://127.0.0.1:20128/v1}"
export MINI_SWE_AGENT_OUTPUT_BADGE=false 2>/dev/null || true

exec mini -t "$TASK" --yolo -m "openai/$MODEL"
