# Verify — Uninstall DSH — 2026-12-15

Environment: Windows 11 + WSL2 Ubuntu 24.04. Perintah dijalankan di sesi ini.

| Langkah | Perintah | Hasil | Output | Artefak |
|---|---|---|---|---|
| App uninstall | `Uninstall DeepSeek Harness.exe /currentuser /S` | PASS | `uninstaller_exit=0` | registrasi uninstall kosong |
| Direktori app hilang | `Test-Path 'C:\Users\Pongo\AppData\Local\Programs\DeepSeek Harness'` | PASS | `install_dir_exists=False` | — |
| Entry uninstall hilang | query `HKCU\...\Uninstall` untuk `DeepSeek Harness` | PASS | `uninstall_entry_exists=False` | — |
| Runtime Electron hilang | WSL `test ! -e '/mnt/c/Users/Pongo/AppData/Roaming/@deepseek-ai/dsh-desktop'` | PASS | `GONE ...dsh-desktop` | — |
| Profil `~/.dsh` hilang | WSL `test ! -e '/mnt/c/Users/Pongo/.dsh'` | PASS | `GONE /mnt/c/Users/Pongo/.dsh` | backup di bawah |
| Backup profil | `cp -a` ke `~/backups/dsh-uninstall-20261215T0815/.dsh` | PASS | direktori `700`, `.credentials.yaml` `600`; file backup ada | `~/backups/dsh-uninstall-20261215T0815/` |
| Env khusus DSH dicabut | `Get/SetEnvironmentVariable ROUTERKU_API_KEY` (User) | PASS | `ROUTERKU_API_KEY_removed length=35`; verifikasi ulang `ROUTERKU_API_KEY_set=False` | — |
| Key 9Router khusus DSH dicabut | `DELETE apiKeys id=261f9f8a-… name=dsh-windows-2026-12` (podman unshare) | PASS | `revoked dedicated DSH key; deleted_rows=1`; row count `0` | — |
| 9Router tetap sehat | `curl http://127.0.0.1:20128/api/health` | PASS | `{"ok":true}`; service `active` | — |
| OpenCode tetap punya alias | `opencode models \| grep ^9router/` | PASS | 8 baris: build, claude, coding, craft, gemini-efka, plan, re, researcher | — |

Catatan: proses PowerShell interaktif di sesi ini masih memegang salinan lama `ROUTERKU_API_KEY`
pada environment prosesnya; tidak ada nilai yang ditulis ke disk selain backup di atas.
