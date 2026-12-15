# INSTALL — satu sistem, banyak harness

Golden Code Engineering System adalah **config tunggal**: aturan (`AGENTS.md`),
memori (`docs/STATE.md`, `docs/GLOSSARY.md`, ADR, evidence), skill, dan ledger tool
hidup di satu repo ini. Yang berbeda per harness hanya **adapter tipis** yang
memuat core itu ke format masing-masing harness (direktori skill, registrasi MCP,
plugin). Siapa pun bisa memasangnya dengan satu prompt copy-paste ke coding agent
apa pun — agent yang menjalankan installer, bukan kamu mengetik belasan perintah.

## Prompt 1-perintah (copy-paste ini ke agent-mu)

```
Install Golden Code Engineering System di mesin ini:
1. Clone https://github.com/EfkaStudio-prd/Golden-Code-Engineering-System- (bila belum ada)
   ke folder pilihanmu dan jadikan folder kerjanya.
2. Baca INSTALL.md repo itu, lalu jalankan installernya untuk harness yang sedang
   kamu jalankan: bash tools/install-golden.sh --harness <harness-mu>
   (pilihan harness: opencode, codex, claude, pi, cursor, copilot, gemini)
3. Tunjukkan rencana/setup yang akan diubah sebelum menjalankannya; jangan timpa
   konfigurasi harness yang sudah ada tanpa backup.
4. Setelah selesai, verifikasi: jalankan ~/.local/bin/rea mcp doctor dan cek
   daftar skill yang ter-load. Laporkan apa yang terpasang, versi/pin-nya, dan
   langkah restart yang harus kulakukan. Jangan salin atau cetak secret apa pun.
```

## Manual (tanpa agent)

```bash
git clone https://github.com/EfkaStudio-prd/Golden-Code-Engineering-System- golden
cd golden
bash tools/install-golden.sh --harness opencode   # ganti sesuai harness-mu
bash tools/install-golden.sh --harness opencode --dry-run   # lihat rencana saja
```

Lalu **restart harness sepenuhnya** (tutup sesi, buka baru) supaya skill, plugin,
dan MCP termuat. Rahasia (kunci API, login, token) **tidak** ikut terpasang —
semuanya tetap per-mesin, sesuai aturan di `AGENTS.md`.

## Adapter per harness

| Harness | Skill masuk ke | REA setup | Superpowers | gstack | Catatan |
|---|---|---|---|---|---|
| OpenCode | `~/.config/opencode/skills/` | `--client opencode` | plugin git di `opencode.json` | `./setup --host opencode` | **Terbukti penuh 2026-12-15** (103 skill dirs) |
| Codex | `~/.codex/skills/` | `--client codex` | marketplace `/plugins` | `./setup --host codex` | |
| Claude Code | `~/.claude/skills/` | `--client claude_code` | `/plugin install superpowers@claude-plugins-official` | `./setup` (default) | |
| Pi | `~/.pi/agent/skills/` | `--client pi` | `pi install git:github.com/obra/superpowers` | tidak didukung | **Terbukti 2026-12-15**: 67 skill + Superpowers package + REA MCP 285 tool; smoke `PI-GOLDEN-OK` jawab via provider 9Router |
| Cursor | `~/.cursor/skills/` | `--client cursor` | marketplace | `./setup --host cursor` (experimental) | |
| Copilot CLI | `~/.copilot/skills/` | `--client copilot_cli` | marketplace obra | `./setup --host copilot` (experimental) | |
| Gemini CLI | `~/.gemini/skills/` | `--client gemini_cli` | extension | `./setup --host gemini` (experimental) | |

Installer otomatis memasang yang bisa dipasang dari shell, dan mencetak perintah
marketplace bila harness mewajibkan langkah di dalam UI agent (Superpowers di
Codex/Claude). Ekosistem lain punya installer natif sendiri yang tetap bisa dipakai
per komponen — installer kita tidak menggantikannya, hanya menjahitnya:

- wshobson/agents: `make install-opencode|install-pi|install-copilot|...` (katalog penuh 94 plugin)
- mattpocock/skills: `npx skills@latest add mattpocock/skills -a <agent>` / plugin marketplace
- planning-with-files: `npx skills add OthmanAdi/planning-with-files --skill planning-with-files -g`
- spec-kit: `uv tool install specify-cli`, lalu `specify init <proyek> --integration <kunci>`
- gstack: `./setup --host <harness>` dari clone vendor

## Yang ikut terpasang (pin di `vendor/manifest.json`)

REA 7.1.0 (MCP, 285 tool) · skill EES kit · Superpowers (plugin) · gstack Core pack ·
mattpocock skills (26) · Anthropic skills subset (8, termasuk docx/pdf/pptx/xlsx) ·
planning-with-files · 20 skill context-engineering · 7 check-skills best-of-harnesses ·
4 skill wshobson terkurasi · spec-kit CLI 1.5.0. Sandcastle dan OpenAI Agents SDK
hanya di-vendor sebagai referensi (runtime per-proyek bila butuh) — lihat ADR 0009.

## Verifikasi setelah install

1. Restart harness, tanya agent: "skill apa saja yang kamu punya?" — harus muncul
   kelompok di atas di samping skill bawaan harness.
2. `~/.local/bin/rea mcp doctor` → `healthy: true`.
3. `specify --version` → versi terpin di TOOLS.md.
4. Set `SUPERPOWERS_DISABLE_TELEMETRY=1` bila tidak ingin logo telemetry Superpowers termuat.

## Rollback

Hapus symlink skill yang dibuat installer dari direktori skill harness, hapus
entri plugin `superpowers@...` dari `opencode.json` (backup installer ada di
sampingnya, berekstensi `.bak-*`), jalankan `uv tool uninstall specify-cli`, dan
untuk gstack ikuti `docs/uninstall.md` di clone vendor-nya. Folder vendor
(`~/.local/share/golden/vendor`) aman dihapus kapan pun.
