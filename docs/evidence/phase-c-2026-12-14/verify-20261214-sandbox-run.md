# Verify — sandbox-run wrapper — 2026-12-14

Lingkungan: Ubuntu-24.04, podman 4.9.3 rootless, wrapper `worker/sandbox-run.sh`.

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| Echo keluar | `sandbox-run.sh echo HELLO-FROM-SANDBOX` | PASS | `HELLO-FROM-SANDBOX` | — |
| Rootfs read-only | `sh -c "touch /etc/nope"` | PASS | `Read-only file system` → `RO-CONFIRMED` | — |
| Mount work dir (ro) | `--work /tmp/cm-audit ls /work` | PASS | listing tampil; `touch /work/x` ditolak | — |
| Jaringan blokir | `wget http://example.com` | PASS | `NET-BLOCKED` | — |

## Kesimpulan

Wrapper sandbox siap dipakai sebagai jembatan Windows→WSL→container:
`pwsh tools/wsl.ps1 "bash <repo>/worker/sandbox-run.sh --work <dir> <cmd>"`.
Batas sesuai ADR 0004: image pinned by digest, network none, read-only rootfs, mount work dir
read-only kecuali diminta lain secara eksplisit.
