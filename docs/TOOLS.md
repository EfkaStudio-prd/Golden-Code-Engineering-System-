# TOOLS

Satu baris per tool pihak ketiga. Isi lewat intake, bukan sambil jalan.

| Nama | Sumber | Pin | Lisensi | Scope | Alasan | Hasil scan | Biaya konteks | Rollback | Tanggal | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| REA (`rea-agents`) | github.com/morluto/rea | 7.1.0 | lihat repo | WSL MCP | mesin RE utama: 285 tool, Ghidra/JADX/rizin/capa | `rea mcp doctor` PASS; digest katalog cocok | MCP server, tool dimuat sesuai kebutuhan | `npm i -g --prefix ~/.local rea-agents@7.0.0` | 2026-12-14 | keep |
| opencode | opencode.ai | 2.5.1 | MIT | WSL | agent peer + kit EES | `ees doctor` 22 PASS | — | reinstall | 2026-12-14 | keep |
| 9Router | github.com/decolua/9router | 0.6.2 (digest di efka-production) | MIT | WSL | gateway OpenAI-compatible; alias plan/build/... | health ok; 8/8 alias chat+tool; OpenCode e2e | container ~985 MB | stop service, restore DB backup | 2026-12-14 | keep |
| DeepSeek Harness (DSH) | — | 0.3.0-rc.2 (di-uninstall 2026-12-15) | — | Windows | dulu control plane; diganti OpenCode WSL | uninstaller exit 0; direktori + env + key khusus dicabut | — | reinstall dari backup `~/backups/dsh-uninstall-20261215T0815/` | 2026-12-15 | remove |
| EES kit | github.com/EfkaStudio-prd/Efka-Engineering-System-Fable-5.2MAX | 2.0.0-rc.1 | lihat repo | WSL proyek | gerbang G/R/C, guard | 323 fixture ALL PASS | — | `ees uninstall` | 2026-12-14 | keep |
| mini-swe-agent | github.com/SWE-agent/mini-swe-agent (PyPI) | 2.4.6 | MIT | WSL | subagent loop test/fix/CI-CD; headless `--yolo` | task 2/2 PASS (`BRIDGE-MINI-OKCONFIRMED`) | 1 proses + shell | `uv tool uninstall mini-swe-agent` | 2026-12-14 | keep |
| podman | podman.io | 4.9.3 rootless | Apache-2.0 | WSL | batas eksekusi | boundary test PASS | none | hapus paket | 2026-12-14 | keep |
| alpine (image) | docker.io/library/alpine | `sha256:d9e853e8…` | MIT | sandbox | rootfs minimal pinned | digest pinned | none | `podman rmi` | 2026-12-14 | keep |
| Ghidra | NSA | 12.2 | Apache-2.0 | WSL | analisis native/firmware | headless smoke PASS | JDK 21 | `rm -rf ~/.ees/runtime/ghidra` | 2026-12-14 | keep |
| JADX | skylot/jadx | 1.5.7 | Apache-2.0 | WSL | decompile APK | `--version` + bridge PASS | JDK 21 | `rm -rf ~/.ees/runtime/jadx-1.5.7` | 2026-12-14 | keep |
| frida | frida.re | 17.23.2 (terpasang, script belum) | wxWindows | WSL | instrumentasi dinamis | **belum** — install-script diblokir kebijakan npm | native addon | `npm rm -g --prefix ~/.local frida` | 2026-12-14 | pending |
| Agent Reach | github.com/Panniantong/Agent-Reach | 1.6.2 (release wheel) | MIT | WSL uv tool | web/GitHub/video/social read channels; skill | versi + setup PASS; kanal jaringan UNVERIFIED | CLI + private bili-cli 0.6.2 | `uv tool uninstall agent-reach`; periksa `~/.agent-reach/` & skill sebelum bersihkan | 2026-12-15 | keep (kanal bertahap) |
| Browser Use | github.com/browser-use/browser-use | 1.0.12 (`browser-harness` 0.1.16) | MIT | WSL uv tool | CDP browser automation | versi + CLI help PASS; browser task NOT_RUN | CLI + browser worker | `uv tool uninstall browser-use` | 2026-12-15 | keep (khusus browser) |

## Catatan

- `frida`: npm menolak menjalankan install-script. Agar berfungsi perlu
  `npm i -g --allow-scripts=frida`, yang berarti mengizinkan kode build pihak ketiga berjalan.
  Keputusan ditunda sampai ada kebutuhan nyata akan instrumentasi dinamis.
- Agent Reach menggunakan wheel rilis GitHub, bukan PyPI (`agent-reach` PyPI adalah proyek berbeda). Setup menyiapkan kanal default tetapi doctor menandai semuanya `unverified`; jangan klaim akses live sebelum `agent-reach check <channel>`.
- Setiap penambahan wajib punya baris di sini **sebelum** dipakai di tugas nyata.
