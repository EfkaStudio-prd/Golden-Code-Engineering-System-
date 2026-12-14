#!/usr/bin/env bash
# sandbox-run: jalankan perintah di dalam container alpine pinned dengan batas keras.
# Pemakaian: sandbox-run.sh [--work DIR] <perintah> [args...]
#   --work DIR  mount DIR (read-only) ke /work dan jadikan workdir
# Batas: --network none --read-only --tmpfs /tmp, image pinned by digest (ADR 0004).
set -euo pipefail

IMAGE=$(podman images --digests --format '{{.Repository}}@{{.Digest}}' | grep 'docker.io/library/alpine' | head -1)
if [ -z "$IMAGE" ]; then
  echo "sandbox-run: tidak ada image alpine pinned — pull & pin dulu (docs/TOOLS.md)" >&2
  exit 2
fi

WORK=""
if [ "${1:-}" = "--work" ]; then
  WORK="${2:?--work butuh direktori}"
  shift 2
  [ -d "$WORK" ] || { echo "sandbox-run: direktori tidak ada: $WORK" >&2; exit 2; }
fi

RUN=(podman run --rm --network none --read-only --tmpfs /tmp)
if [ -n "$WORK" ]; then
  RUN+=(-v "$WORK:/work:ro" --workdir /work)
fi

exec "${RUN[@]}" "$IMAGE" "$@"
