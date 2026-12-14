# TOOLS

Satu baris per tool pihak ketiga. Isi lewat intake, bukan sambil jalan.

| Nama | Sumber | Pin | Lisensi | Scope | Alasan | Hasil scan | Biaya konteks | Rollback | Tanggal | Verdict |
|---|---|---|---|---|---|---|---|---|---|---|
| REA (`rea-agents`) | github.com/morluto/rea | 7.1.0 | lihat repo | WSL MCP | mesin RE utama: 285 tool, Ghidra/JADX/rizin/capa | `rea mcp doctor` PASS; digest katalog cocok | MCP server, tool dimuat sesuai kebutuhan | `npm i -g --prefix ~/.local rea-agents@7.0.0` | 2026-12-14 | keep |
| opencode | opencode.ai | 2.5.1 | MIT | WSL | agent peer + kit EES | `ees doctor` 22 PASS | — | reinstall | 2026-12-14 | keep |
| 9Router | github.com/decolua/9router | 0.6.2 (digest di efka-production) | MIT | Windows DSH ↔ WSL | gateway OpenAI-compatible; alias plan/build/... | health ok; 8/8 alias chat+tool; DSH headless e2e | container ~985 MB | stop service, restore DB backup | 2026-12-14 | keep |
| EES kit | github.com/EfkaStudio-prd/Efka-Engineering-System-Fable-5.2MAX | 2.0.0-rc.1 | lihat repo | WSL proyek | gerbang G/R/C, guard | 323 fixture ALL PASS | — | `ees uninstall` | 2026-12-14 | keep |
| mini-swe-agent | github.com/SWE-agent/mini-swe-agent (PyPI) | 2.4.6 | MIT | WSL | subagent loop test/fix/CI-CD; headless `--yolo` | task 2/2 PASS (`BRIDGE-MINI-OKCONFIRMED`) | 1 proses + shell | `uv tool uninstall mini-swe-agent` | 2026-12-14 | keep |
| podman | podman.io | 4.9.3 rootless | Apache-2.0 | WSL | batas eksekusi | boundary test PASS | none | hapus paket | 2026-12-14 | keep |
| alpine (image) | docker.io/library/alpine | `sha256:d9e853e8…` | MIT | sandbox | rootfs minimal pinned | digest pinned | none | `podman rmi` | 2026-12-14 | keep |
| Ghidra | NSA | 12.2 | Apache-2.0 | WSL | analisis native/firmware | headless smoke PASS | JDK 21 | `rm -rf ~/.ees/runtime/ghidra` | 2026-12-14 | keep |
| JADX | skylot/jadx | 1.5.7 | Apache-2.0 | WSL | decompile APK | `--version` + bridge PASS | JDK 21 | `rm -rf ~/.ees/runtime/jadx-1.5.7` | 2026-12-14 | keep |
| frida | frida.re | 17.23.2 (terpasang, script belum) | wxWindows | WSL | instrumentasi dinamis | **belum** — install-script diblokir kebijakan npm | native addon | `npm rm -g --prefix ~/.local frida` | 2026-12-14 | pending |

## Catatan

- `frida`: npm menolak menjalankan install-script. Agar berfungsi perlu
  `npm i -g --allow-scripts=frida`, yang berarti mengizinkan kode build pihak ketiga berjalan.
  Keputusan ditunda sampai ada kebutuhan nyata akan instrumentasi dinamis.
- Setiap penambahan wajib punya baris di sini **sebelum** dipakai di tugas nyata.
