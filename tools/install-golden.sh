#!/usr/bin/env bash
# install-golden.sh — pasang Golden Code Engineering System ke satu harness coding agent.
#
# Core tunggal (repo ini) + adapter per harness. Vendor terpin di-clone ke
# ~/.local/share/golden/vendor (bukan ke dalam repo), skill terkurasi di-link
# ke direktori skill harness target, REA + spec-kit CLI dipasang bila tersedia.
# Idempotent: link yang sudah ada dilewati. Rahasia TIDAK ikut (konfigurasi
# lokal harness tetap milik mesin ini).
#
# Pakai: bash tools/install-golden.sh [--harness opencode|codex|claude|pi|cursor|copilot|gemini]
#                                   [--dry-run] [--skip-clis] [--skip-gstack]
set -euo pipefail

HARNESS=opencode
DRY=0; SKIP_CLIS=0; SKIP_GSTACK=0
while [ $# -gt 0 ]; do
  case "$1" in
    --harness) HARNESS=$2; shift 2;;
    --dry-run) DRY=1; shift;;
    --skip-clis) SKIP_CLIS=1; shift;;
    --skip-gstack) SKIP_GSTACK=1; shift;;
    *) echo "argumen tidak dikenal: $1" >&2; exit 2;;
  esac
done

VENDOR="${GOLDEN_VENDOR:-$HOME/.local/share/golden/vendor}"
run() { if [ "$DRY" = 1 ]; then echo "DRY: $*"; else "$@"; fi; }

# --- target skill dir + REA client id per harness ---------------------------
case "$HARNESS" in
  opencode) SKILL_DIR="$HOME/.config/opencode/skills"; REA_CLIENT=opencode; GSTACK_HOST=opencode;;
  codex)    SKILL_DIR="$HOME/.codex/skills";          REA_CLIENT=codex;    GSTACK_HOST=codex;;
  claude)   SKILL_DIR="$HOME/.claude/skills";         REA_CLIENT=claude_code; GSTACK_HOST=claude;;
  pi)       SKILL_DIR="$HOME/.pi/agent/skills";       REA_CLIENT=pi;       GSTACK_HOST="";;
  cursor)   SKILL_DIR="$HOME/.cursor/skills";         REA_CLIENT=cursor;   GSTACK_HOST=cursor;;
  copilot)  SKILL_DIR="$HOME/.copilot/skills";        REA_CLIENT=copilot_cli; GSTACK_HOST=copilot;;
  gemini)   SKILL_DIR="$HOME/.gemini/skills";         REA_CLIENT=gemini_cli; GSTACK_HOST=gemini;;
  *) echo "harness tidak dikenal: $HARNESS" >&2; exit 2;;
esac
echo "harness=$HARNESS skill_dir=$SKILL_DIR vendor=$VENDOR dry=$DRY"

# --- 1. vendor terpin (repo|dir|sha) ---------------------------------------
clone_pin() { # repo dir sha
  local repo=$1 dir=$2 sha=$3
  if [ -d "$VENDOR/$dir/.git" ]; then
    local cur; cur=$(git -C "$VENDOR/$dir" rev-parse HEAD)
    [ "$cur" = "$sha" ] && { echo "vendor ok $dir"; return; }
    echo "vendor $dir di $cur, pindah ke pin $sha"; run git -C "$VENDOR/$dir" fetch -q --depth 1 origin "$sha"; run git -C "$VENDOR/$dir" checkout -q "$sha"; return
  fi
  echo "clone $repo -> $dir @ ${sha:0:12}"
  run mkdir -p "$VENDOR/$dir"
  run git -C "$VENDOR/$dir" init -q
  run git -C "$VENDOR/$dir" remote add origin "$repo"
  run git -C "$VENDOR/$dir" fetch -q --depth 1 origin "$sha"
  run git -C "$VENDOR/$dir" checkout -q FETCH_HEAD
}
run mkdir -p "$VENDOR" "$SKILL_DIR"
clone_pin https://github.com/mattpocock/skills skills 665a2d04a818b88e57e5f535f958794134857c25
clone_pin https://github.com/obra/superpowers superpowers 522986dabe61efd8bee711a6ffe30df679cf6195
clone_pin https://github.com/anthropics/skills anthropics-skills c82f95bc9d46711013adb11f692bcd915f559ce0
clone_pin https://github.com/OthmanAdi/planning-with-files planning-with-files e19a7a10a201e7affea7ff00c1a6bfb21a2444e5
clone_pin https://github.com/muratcankoylan/Agent-Skills-for-Context-Engineering Agent-Skills-for-Context-Engineering 9f062cad10b9d2d46c0aa4206b025be6bb5a85b1
clone_pin https://github.com/RyanAlberts/best-of-Agent-Harnesses best-of-Agent-Harnesses ad84f6ef46aca0af094e604118f0f514aade0394
clone_pin https://github.com/wshobson/agents agents ec7a90c03fcb6a453bf79e14de611b23d04c1c53
clone_pin https://github.com/garrytan/gstack gstack a95ff956a7d9a0f9f997173087eaaf3e942e334c
clone_pin https://github.com/github/spec-kit spec-kit 88a1d6ca2c67abb2b0069bd3e77b1d869582a76d
clone_pin https://github.com/mattpocock/sandcastle sandcastle 7018896fad02cd3211259102f38b228edd5a1a72
clone_pin https://github.com/openai/openai-agents-python openai-agents-python 00133bb9649738545f0a2454813a272b9c2d5c18

# --- 2. link skill terkurasi -------------------------------------------------
link() { # path
  local src=$VENDOR/$1 n; n=$(basename "$1")
  [ -e "$SKILL_DIR/$n" ] && { echo "skip $n"; return; }
  run ln -s "$src" "$SKILL_DIR/$n"; echo "link $n"
}
for d in "$VENDOR"/skills/skills/engineering/*/ "$VENDOR"/skills/skills/productivity/*/; do
  [ -d "$d" ] && link "skills/skills/${d##*skills/skills/}"; done
for n in docx pdf pptx xlsx skill-creator mcp-builder webapp-testing frontend-design; do link "anthropics-skills/skills/$n"; done
link "planning-with-files/skills/planning-with-files"
for d in "$VENDOR"/Agent-Skills-for-Context-Engineering/skills/*/; do
  [ -d "$d" ] && link "Agent-Skills-for-Context-Engineering/skills/$(basename "$d")"; done
for n in agents-md-checker claim-check guardrail-tester sandbox-check session-waste-report rules-to-guards tool-design-checker; do link "best-of-Agent-Harnesses/skills/$n"; done
for n in code-review-excellence debugging-strategies git-advanced-workflows error-handling-patterns; do link "agents/plugins/developer-essentials/skills/$n"; done

# --- 3. Superpowers: plugin resmi per harness -------------------------------
case "$HARNESS" in
  opencode)
    python3 - "$HOME/.config/opencode/opencode.json" "$DRY" <<'PYEOF'
import json,pathlib,shutil,sys,datetime
p=pathlib.Path(sys.argv[1]); dry=sys.argv[2]=="1"
d=json.loads(p.read_text()); entry="superpowers@git+https://github.com/obra/superpowers.git"
pl=d.setdefault("plugins",[])
if entry not in pl:
    print("superpowers: tambah plugin ke opencode.json", "(dry)" if dry else "")
    if not dry:
        shutil.copy2(p, p.with_suffix(".json.bak-"+datetime.datetime.now().strftime("%Y%m%dT%H%M%S")))
        pl.append(entry); p.write_text(json.dumps(d,indent=2)+"\n")
else: print("superpowers: plugin sudah terdaftar")
PYEOF
    ;;
  pi) command -v pi >/dev/null && run pi install git:github.com/obra/superpowers || echo "superpowers(pi): jalankan manual: pi install git:github.com/obra/superpowers";;
  codex) echo "superpowers(codex): di dalam Codex jalankan /plugins -> cari Superpowers -> Install";;
  claude) echo "superpowers(claude): /plugin install superpowers@claude-plugins-official";;
  *) echo "superpowers($HARNESS): lihat https://github.com/obra/superpowers#installation";;
esac
echo "catatan: set SUPERPOWERS_DISABLE_TELEMETRY=1 di environment bila tidak ingin logo telemetry Superpowers termuat."

# --- 4. gstack (setup resmi; opencode/claude/codex/...) ---------------------
if [ "$SKIP_GSTACK" = 0 ] && [ -n "$GSTACK_HOST" ]; then
  echo "gstack: ./setup --host $GSTACK_HOST --yes --no-browser (download Bun terpin+checksum; skills ke $SKILL_DIR)"
  if [ "$DRY" = 0 ]; then (cd "$VENDOR/gstack" && timeout 900 ./setup --host "$GSTACK_HOST" --yes --no-browser | tail -5); fi
else
  echo "gstack: dilewati (pi tidak didukung gstack, atau --skip-gstack)"
fi

# --- 5. CLI: REA + spec-kit ---------------------------------------------------
if [ "$SKIP_CLIS" = 0 ]; then
  if command -v npm >/dev/null; then
    run npm install -g --prefix "$HOME/.local" rea-agents@latest
    run "$HOME/.local/bin/rea" setup --client "$REA_CLIENT" --yes
  else echo "REA: npm tidak ada — lewati (lihat https://rea.tools/get-started/)"; fi
  if command -v uv >/dev/null; then
    run uv tool install specify-cli
  else echo "spec-kit: uv tidak ada — lewati (lihat https://github.com/github/spec-kit)"; fi
fi

cat <<EOF
SELESAI (harness=$HARNESS).
Langkah wajib berikut:
1. Restart $HARNESS sepenuhnya agar skill + plugin termuat.
2. Verifikasi: minta agent menjalankan: rea mcp doctor (REA) dan cek daftar skill.
3. Rahasia tidak ikut terpasang — login/provider harness tetap per-mesin.
Vendor terpin: $VENDOR (manifest: vendor/manifest.json di repo ini).
EOF
