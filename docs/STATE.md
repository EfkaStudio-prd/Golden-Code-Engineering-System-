# STATE

Last updated: 2026-12-15 by agent (opencode) — DSH di-uninstall atas permintaan user.

| Item | Gate/status | Perubahan terakhir | Pertanyaan terbuka | Bukti |
|---|---|---|---|---|
| repo-bootstrap | PASS | 2026-12-14 repo kosong di-clone, fondasi ditulis, commit pertama | — | commit `36d8094` |
| rea-upgrade-7.1.0 | PASS | 2026-12-14 `npm i -g --prefix ~/.local rea-agents@7.1.0`; self-test 285 tool, 6 prompt, digest cocok | frida install-script belum diizinkan | `rea mcp doctor` (log sesi) |
| global-agents | PASS | 2026-12-14 `~/.dsh/AGENTS.md` ditulis dan termuat di sesi berjalan | — | `docs/evidence/phase-b-2026-12-14/` |
| skills-install | PASS | 2026-12-14 4 skill dipasang sebagai junction ke repo; katalog 61 → 65 dan dikenali DSH | — | `docs/evidence/phase-b-2026-12-14/` |
| worker-bootstrap | PASS | 2026-12-14 user pilih distro yang ada; isolasi via podman container, wsl.conf tidak diubah | — | `worker/`, `docs/decisions/0004` |
| podman-boundary | PASS | 2026-12-14 container: RO-OK, TMPFS-OK, C-HIDDEN, NET-BLOCKED pada image pinned | — | `docs/evidence/phase-c-2026-12-14/` |
| sandbox-run-wrapper | PASS | 2026-12-14 `worker/sandbox-run.sh` diuji 4/4: echo, RO rootfs, mount ro, net block | — | `docs/evidence/phase-c-2026-12-14/verify-20261214-sandbox-run.md` |
| context-mode-audit-source | PASS | 2026-12-14 source 25.7k baris: tanpa lifecycle script, spawn hanya di setup engine; pakai MCP server mode saja | — | `docs/decisions/0003` |
| golden-bridge-mcp | PASS | 2026-12-14 MCP server zero-deps + bundle terpasang; `mcp__golden__sandbox_run/verify/rea_status` hidup di DSH; boundary teruji dari jalur penuh (RO, C-HIDDEN, NET-BLOCKED) | — | `docs/evidence/phase-d-2026-12-14/` |
| plugin-shortlist-audit | DONE | 2026-12-14 gstack = referensi pola (bukan plugin); verification-receipt = source tak terbaca; context-mode = ditunda (YAGNI); 0 plugin terpasang | — | `docs/decisions/0005` |
| opencode-upgrade | DONE | 2026-12-14 jalur resmi `opencode upgrade`: 2.5.1 sudah terbaru; EES doctor 13 PASS / 0 FAIL | — | `docs/decisions/0005` |
| mini-swe-agent-subagent | PASS | 2026-12-14 mini 2.4.6 di WSL; wrapper `worker/mini/mini-run.sh`; key via WSLENV tanpa salinan di WSL; task 2/2 PASS | hanya untuk repo terpercaya (bukan sandbox) | `docs/decisions/0006`, `docs/evidence/phase-e-2026-12-14/` |
| harness-landscape-tools | PASS (install/CLI) | 2026-12-15 Agent Reach 1.6.2 + Browser Use 1.0.12 di WSL; Agent Reach setup selesai | kanal reach online + browser/CDP task belum diuji | `docs/decisions/0007-harness-landscape-adoption.md`, `docs/evidence/harness-tools-install/2026-12-15.md` |
| multi-harness-ecosystem | DONE | 2026-12-15 `tools/install-golden.sh` + `INSTALL.md` (1 prompt copy-paste); 67 skill ter-link + plugin Superpowers + gstack (opencode) + specify-cli 1.5.0; REA 7.1.0 sudah latest, registrasi di-refresh, doctor healthy | harness codex/claude/cursor/copilot/gemini belum teruji di mesin ini (pi teruji e2e 2026-12-15); sandcastle/openai-agents vendor-ref | `docs/decisions/0009-multi-harness-ecosystem.md`, `INSTALL.md`, `vendor/manifest.json` |
| context-mode-audit | PASS | 2026-12-14 package.json + lisensi Elastic-2.0 diverifikasi; PASS masuk shortlist | — | `docs/decisions/0003-context-mode-audit.md` |
| dsh-uninstall | DONE | 2026-12-15 app DSH (`0.3.0-rc.2`), `~/.dsh`, dan runtime Electron dihapus; env `ROUTERKU_API_KEY` + key 9Router khusus DSH (`dsh-windows-2026-12`) dicabut; `~/.dsh` dibackup ke `~/backups/dsh-uninstall-20261215T0815/`. OpenCode + 9Router tetap aktif | rollback hanya dari backup | `docs/evidence/dsh-uninstall-20261215/` |
| wsl-execution-plane | PLANNED | 2026-12-14 rencana H0–H5 ditulis | distro worker terpisah vs distro yang ada | `plan-sandbox-architecture-2026-12-13.md` |
| plugin-community | TODO | 2026-12-14 semua repo terverifikasi ada | pilih ≤5 plugin, audit dulu | daftar di `docs/decisions/0002` |

## Now

**DSH sudah di-uninstall** — orkestrator utama sekarang OpenCode di WSL (tetap pakai 9Router).
**Fase D + E selesai sebelumnya** — jembatan MCP (`mcp__golden__*`) dan **mini-swe-agent 2.4.6**
terpasang sebagai subagent WSL. Pembagian kerja agent ada di `docs/decisions/0006`; penggantian
DSH tercatat di `docs/decisions/0008`. Sistem kini terpasang sebagai paket
multi-harness yang bisa diinstall siapa pun lewat `INSTALL.md` (`docs/decisions/0009`).

## Next three actions

1. `doctor.ps1` anti-drift: cek REA versi+doctor, podman rootless + digest, bundle golden-bridge, skills 4/4, mini, git remote.
2. Kasus RE pertama lewat pipeline baru (`re-intake` → `mcp__golden__sandbox_run` → REA) — butuh target dari user.
3. Adopsi pola EES (`playbooks/`, `prompts/`, `teams/`) ke `skills/` saat ada kebutuhan nyata.
4. Uji kanal Agent Reach/browser pada kebutuhan nyata; lanjutkan `doctor.ps1` anti-drift untuk tool WSL.

## Terpasang (terverifikasi)

| Tool | Versi | Lokasi | Catatan |
|---|---|---|---|
| REA | 7.1.0 | WSL `~/.local` | 285 tool MCP, protocol 2025-11-25; registrasi opencode di-refresh 2026-12-15 |
| Opencode | 2.5.1 | WSL `~/.opencode/bin` | kit EES 2.0.0-rc.1 + ekosistem multi-harness (103 direktori skill) |
| spec-kit CLI | 1.5.0 (uv tool) | WSL | `specify` SDD lintas-harness |
| Pi | 1.10.0 | WSL `~/.local` | 67 skill ter-link + package Superpowers + REA MCP 285 tool + provider 9Router (8 alias); smoke `PI-GOLDEN-OK` |
| Superpowers + gstack | plugin git `522986da` / 1.111.7.0 | WSL opencode | gstack browser off (`--no-browser`) |
| podman | 4.9.3 rootless | WSL | alpine digest pinned |
| Ghidra | 12.2 | WSL `~/.ees/runtime` | headless teruji |
| JADX | 1.5.7 | WSL `~/.ees/runtime` | MCP bridge teruji |
| context-mode | 2.2.20 | Windows | Elastic-2.0; shortlist plugin pertama |
| Agent Reach | 1.6.2 | WSL uv tool | setup PASS; kanal jaringan UNVERIFIED |
| Browser Use | 1.0.12 (`browser-harness` 0.1.16) | WSL uv tool | CLI PASS; sesi browser NOT_RUN |

## Jangan disentuh

- Backup uninstall DSH `~/backups/dsh-uninstall-20261215T0815/` (mengandung kredensial DSH lama).
- SSH key di WSL.
