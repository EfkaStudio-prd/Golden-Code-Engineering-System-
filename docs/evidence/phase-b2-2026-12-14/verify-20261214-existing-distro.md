# Verify — Phase B2: existing distro hardening — 2026-12-14

Lingkungan: Ubuntu-24.04 (dipilih oleh user untuk execution plane).

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| WSL config | `cat /etc/wsl.conf` | INFO | ada `[boot]`, `[user]`, **tidak ada** `[automount]` atau `[interop]` | — |
| Podman | `podman --version` | PASS | `4.9.3` | — |
| REA | `rea --version` | PASS | `7.1.0` | — |
| REA MCP | `rea mcp doctor` | PASS | `initialize,true,rea@7.1.0; protocol=2025-11-25`; `inventory:tools,true,expected=285` | log sesi |

## Catatan

- Distro yang ada **belum** punya `automount` dan `interop` di wsl.conf.
- Untuk memenuhi aturan "sandbox", perlu:
  ```ini
  [automount]
  enabled = false

  [interop]
  enabled = false
  ```
- Podman dan REA sudah terpasang dan lulus self-test.

## Keputusan

**Tindakan**: tambahkan konfigurasi sandbox ke `/etc/wsl.conf` dan verifikasi ulang.

## Next

1. Tambahkan `automount = false` dan `interop = false` ke `/etc/wsl.conf`.
2. Restart WSL dan test ulang.
