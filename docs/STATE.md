# STATE

Last updated: 2026-12-14 by lead (Golden Code System).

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
| context-mode-audit | PASS | 2026-12-14 package.json + lisensi Elastic-2.0 diverifikasi; PASS masuk shortlist | — | `docs/decisions/0003-context-mode-audit.md` |
| dsh-9router-local | PASS | 2026-12-14 route `routerku` DSH desktop → `http://127.0.0.1:20128/v1`; key di Windows env `ROUTERKU_API_KEY`; 8/8 alias terlihat | 297 ID vs 190 live; sesi panjang belum di-switch | `docs/evidence/dsh-9router-20261214/` |
| wsl-execution-plane | PLANNED | 2026-12-14 rencana H0–H5 ditulis | distro worker terpisah vs distro yang ada | `plan-sandbox-architecture-2026-12-13.md` |
| plugin-community | TODO | 2026-12-14 semua repo terverifikasi ada | pilih ≤5 plugin, audit dulu | daftar di `docs/decisions/0002` |

## Now

**Fase D + E selesai** — jembatan MCP hidup (`mcp__golden__*`) dan **mini-swe-agent 2.4.6**
terpasang sebagai subagent WSL (loop test/fix/CI-CD di repo terpercaya; key via WSLENV, tanpa
salinan di WSL). Pembagian kerja agent ada di `docs/decisions/0006`.

## Next three actions

1. `doctor.ps1` anti-drift: cek REA versi+doctor, podman rootless + digest, bundle golden-bridge, skills 4/4, mini, git remote.
2. Kasus RE pertama lewat pipeline baru (`re-intake` → `mcp__golden__sandbox_run` → REA) — butuh target dari user.
3. Adopsi pola EES (`playbooks/`, `prompts/`, `teams/`) ke `skills/` saat ada kebutuhan nyata.

## Terpasang (terverifikasi)

| Tool | Versi | Lokasi | Catatan |
|---|---|---|---|
| DSH | 0.2.2-rc.5 | Windows | profil `desktop`; provider 9Router local; `deepseek-flash` reasoning `max` |
| REA | 7.1.0 | WSL `~/.local` | 285 tool MCP, protocol 2025-11-25 |
| Opencode | 2.5.1 | WSL `~/.opencode/bin` | kit EES 2.0.0-rc.1 |
| podman | 4.9.3 rootless | WSL | alpine digest pinned |
| Ghidra | 12.2 | WSL `~/.ees/runtime` | headless teruji |
| JADX | 1.5.7 | WSL `~/.ees/runtime` | MCP bridge teruji |
| context-mode | 2.2.20 | Windows | Elastic-2.0; shortlist plugin pertama |

## Jangan disentuh

- `app.asar` DSH (read-only).
- `~/.dsh/profiles/desktop/cordis.patch.yml` — hanya edit dengan alasan dan backup.
- SSH key di WSL.
