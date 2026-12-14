# STATE

Last updated: 2026-12-14 by DSH (lead) — 9Router local provider wired.

| Item | Gate/status | Perubahan terakhir | Pertanyaan terbuka | Bukti |
|---|---|---|---|---|
| repo-bootstrap | DONE | 2026-12-14 repo kosong di-clone, fondasi ditulis, commit pertama | — | commit pertama |
| rea-upgrade-7.1.0 | PASS | 2026-12-14 `npm i -g --prefix ~/.local rea-agents@7.1.0`; self-test 285 tool, 6 prompt, digest cocok | frida install-script belum diizinkan | `rea mcp doctor` (log sesi 2026-12-14) |
| global-agents | PASS | 2026-12-14 `~/.dsh/AGENTS.md` ditulis dan termuat di sesi berjalan | — | `docs/evidence/phase-b-2026-12-14/` |
| skills-install | PASS | 2026-12-14 4 skill dipasang sebagai junction ke repo; katalog 61 → 65 dan dikenali DSH | — | `docs/evidence/phase-b-2026-12-14/` |
| dsh-9router-local | PASS | 2026-12-14 route `routerku` DSH desktop → `http://127.0.0.1:20128/v1`; key di Windows env `ROUTERKU_API_KEY`; `defaultMaxTokens: 32768`; 8/8 alias terlihat di picker (299 radio button) | 297 ID vs 190 live; sesi panjang belum di-switch | `docs/evidence/dsh-9router-20261214/` |
| wsl-execution-plane | PLANNED | 2026-12-14 rencana H0–H5 ditulis | distro worker terpisah vs distro yang ada | `plan-sandbox-architecture-2026-12-13.md` |
| dsh-hardening | PLANNED | 2026-12-14 rencana P0–P6 | preset izin default | `plan-dsh-hardening-2026-12-13.md` |
| plugin-community | TODO | 2026-12-14 semua repo terverifikasi ada | pilih ≤5 plugin, audit dulu | daftar di `docs/decisions/0002` |

## Now

Fase A (repo + REA) dan fase B (aturan global + 4 skill) selesai dan terverifikasi.
Provider 9Router lokal juga aktif di DSH desktop (route `routerku`, 8 alias); sisa: uji switch di
sesi panjang dan rapikan ID stale. Berikutnya: execution plane (fase C) dan audit satu plugin
(fase F), keduanya menunggu keputusan user soal distro worker dan plugin pertama.

## Next three actions

1. Siapkan `worker/bootstrap.sh` (automount off, interop off, podman rootless, image pinned) — tulis dulu, jalankan setelah user memilih distro terpisah atau yang ada.
2. Audit `mksglu/context-mode` secara read-only: baca source, cek lisensi, cek apa yang dijalankan saat startup, lalu beri verdict.
3. Tentukan jalur upgrade opencode: paket npm `opencode-ai` 1.19.6 adalah lini v1, sedangkan yang terpasang v2.5.1 — verifikasi mekanisme resmi sebelum menyentuh.

## Terpasang (terverifikasi)

| Tool | Versi | Lokasi | Catatan |
|---|---|---|---|
| DSH | 0.2.2-rc.5 | Windows | profil `desktop`; provider 9Router local (8 alias + 297 ID); key di env `ROUTERKU_API_KEY`; model default `deepseek-flash` reasoning `max` |
| REA | 7.1.0 | WSL `~/.local` | 285 tool MCP, protocol 2025-11-25 |
| Opencode | 2.5.1 | WSL `~/.opencode/bin` | kit EES 2.0.0-rc.1 |
| podman | 4.9.3 rootless | WSL | alpine digest pinned |
| Ghidra | 12.2 | WSL `~/.ees/runtime` | headless teruji |
| JADX | 1.5.7 | WSL `~/.ees/runtime` | MCP bridge teruji |

## Jangan disentuh

- `app.asar` DSH (read-only, jangan di-unpack).
- `~/.dsh/profiles/desktop/cordis.patch.yml` — hanya diedit dengan alasan dan backup.
- SSH key di WSL — jangan disalin ke Windows.
