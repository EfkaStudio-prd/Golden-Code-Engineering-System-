# 0008 — DSH dihapus sebagai orchestrator; OpenCode WSL jadi orchestrator

- Status: accepted
- Tanggal: 2026-12-15
- Menggantikan: 0001 (sebagian — keputusan poin 1)

## Konteks

User memerintahkan penghapusan DSH sebagai orkestrator dan, setelah klarifikasi, uninstall penuh:
aplikasi Windows, data profil, dan kredensial runtime-nya. Work utama sekarang dilakukan OpenCode
di WSL melalui 9Router (`9router/plan`, `9router/build`, dst.) dengan sandbox Podman dan REA MCP.

## Keputusan

1. **DSH di Windows di-uninstall sepenuhnya**: app (`Uninstall DeepSeek Harness.exe /currentuser /S`,
   DisplayVersion `0.3.0-rc.2`), direktori `~/.dsh`, runtime Electron
   `AppData/Roaming/@deepseek-ai/dsh-desktop`, dan artefak TEMP `dsh-gui-*.ps1` / `dsh-screen.png`.
2. **Kredensial khusus DSH dicabut**: Windows User env `ROUTERKU_API_KEY` dan API key 9Router
   `dsh-windows-2026-12` (`261f9f8a-c9e2-45a4-adce-93e5e521fcb8`). Key OpenCode/WSL tidak disentuh.
3. **OpenCode (WSL) menjadi orchestrator tunggal**. `AGENTS.md`, `README.md`, `GLOSSARY.md`,
   `TOOLS.md`, dan `STATE.md` diperbarui ke arsitektur ini. `worker/golden-bridge` dan
   `dsh-bundles/golden-bridge` tetap di repo sebagai kode yang dapat dipakai ulang; mereka tidak
   lagi dimuat oleh DSH.
4. **Rollback dipertahankan**: salinan `~/.dsh` di
   `~/backups/dsh-uninstall-20261215T0815/.dsh` (mode `700`; file kredensial `600`). App executable
   tidak dibackup; reinstall memerlukan installer DSH.

## Konsekuensi

- Tidak ada lagi GUI DSH, sesi DSH, `mcp__golden__*` live, atau model picker DSH.
- Windows tetap host aplikasi GUI lain; RE/build tetap hanya di WSL (aturan keras tidak berubah).
- `docs/decisions/0001`, histori evidence Fase B–D, dan `docs/evidence/dsh-9router-20261214/`
  tetap sebagai catatan historis, bukan konfigurasi aktif.
