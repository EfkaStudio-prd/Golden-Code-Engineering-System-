# STATE

Last updated: 2026-12-14 by DSH (lead) — inisialisasi Golden Code Engineering System.

| Item | Gate/status | Perubahan terakhir | Pertanyaan terbuka | Bukti |
|---|---|---|---|---|
| repo-bootstrap | DONE | 2026-12-14 repo kosong di-clone, fondasi ditulis, commit pertama | — | commit pertama |
| rea-upgrade-7.1.0 | PASS | 2026-12-14 `npm i -g --prefix ~/.local rea-agents@7.1.0`; self-test 285 tool, 6 prompt, digest cocok | frida install-script belum diizinkan | `rea mcp doctor` (log sesi 2026-12-14) |
| wsl-execution-plane | PLANNED | 2026-12-14 rencana H0–H5 ditulis | distro worker terpisah vs distro yang ada | `plan-sandbox-architecture-2026-12-13.md` |
| dsh-hardening | PLANNED | 2026-12-14 rencana P0–P6 | preset izin default | `plan-dsh-hardening-2026-12-13.md` |
| plugin-community | TODO | 2026-12-14 semua repo terverifikasi ada | pilih ≤5 plugin, audit dulu | daftar di `docs/decisions/0002` |

## Now

Fondasi sistem ditegakkan. Langkah berikutnya membangun **execution plane** dan **lapisan memori**.

## Next three actions

1. Bootstrap execution plane: distro `worker` (automount off, interop off, podman rootless, image pinned) — H1.
2. Pasang `~/.dsh/AGENTS.md` yang menunjuk ke repo ini, lalu uji di sesi baru — P1.
3. Audit shortlist plugin komunitas (context-mode, verification-receipt, project-memory, protect-files) sebelum satu pun dipasang.

## Terpasang (terverifikasi)

| Tool | Versi | Lokasi | Catatan |
|---|---|---|---|
| DSH | 0.2.2-rc.5 | Windows | profil `desktop`, model `deepseek-flash` reasoning `max` |
| REA | 7.1.0 | WSL `~/.local` | 285 tool MCP, protocol 2025-11-25 |
| Opencode | 2.5.1 | WSL `~/.opencode/bin` | kit EES 2.0.0-rc.1 |
| podman | 4.9.3 rootless | WSL | alpine digest pinned |
| Ghidra | 12.2 | WSL `~/.ees/runtime` | headless teruji |
| JADX | 1.5.7 | WSL `~/.ees/runtime` | MCP bridge teruji |

## Jangan disentuh

- `app.asar` DSH (read-only, jangan di-unpack).
- `~/.dsh/profiles/desktop/cordis.patch.yml` — hanya diedit dengan alasan dan backup.
- SSH key di WSL — jangan disalin ke Windows.
