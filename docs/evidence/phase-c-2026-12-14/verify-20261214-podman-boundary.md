# Verify — Phase C: sandbox boundary di distro bersama — 2026-12-14

Lingkungan: Ubuntu-24.04 (distro yang ada, pilihan user), podman 4.9.3 rootless.
Semua perintah dijalankan di sesi ini.

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| Push commit `3783d80` | `git push -u origin main` (via WSL) | PASS | `624c8ee..3783d80  main -> main` | — |
| Image pinned terlihat | `podman images --digests` | PASS | `docker.io/library/alpine@sha256:d9e853e87e55526f…` | — |
| Container jalan | `podman run … echo RUN-OK` | PASS | `RUN-OK` | — |
| Rootfs read-only | `touch /etc/nope` di container | PASS | `RO-OK` (gagal tulis, seperti diharapkan) | — |
| /tmp writable (tmpfs) | `touch /tmp/ok` | PASS | `TMPFS-OK` | — |
| Host C: tersembunyi | `ls /mnt/c` di container | PASS | `C-HIDDEN` | — |
| Jaringan diblokir | `wget http://example.com` di container | PASS | `NET-BLOCKED` | — |

Perintah lengkap:

```bash
podman run --rm --network none --read-only --tmpfs /tmp \
  docker.io/library/alpine@sha256:d9e853e87e55526f6b2917df91a2115c36dd7c696a35be12163d44e6e2a4b6bc \
  /bin/sh -c '…'   # lima cek di atas
```

## Kesimpulan

Isolasi kode tak dikenal di distro bersama **berfungsi**: meski distro bisa melihat `C:`,
container tidak. Kebijakan resmi ada di ADR 0004.
