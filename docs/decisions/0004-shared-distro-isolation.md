# 0004 — Isolasi di distro bersama: container, bukan wsl.conf

- Status: accepted
- Tanggal: 2026-12-14
- Konteks: user memilih memakai Ubuntu-24.04 yang ada sebagai execution plane (bukan distro
  `worker` terpisah). Rencana awal mematikan `automount` dan `interop` di `/etc/wsl.conf`, tapi
  itu tidak bisa dilakukan di distro bersama ini karena dua hal nyata:
  1. **Git bridge akan mati.** SSH key GitHub hanya ada di WSL, dan repo system of record ada di
     `C:\Users\Pongo\Documents\...`. Semua push/pull lewat `/mnt/c` — automount off = tidak bisa
     sinkron repo sama sekali.
  2. **Ini juga distro harian user** (opencode, EES kit, alur kerja lain). Mematikan automount
     atau interop mengganggu alur yang bukan milik sandbox.

## Keputusan

1. **`/etc/wsl.conf` tidak diubah.** automount dan interop tetap seperti sekarang.
2. **Batas isolasi untuk kode tak dikenal = container podman**, selalu dengan:
   - image pinned (`alpine@sha256:d9e853e87e55...`),
   - `--network none --read-only --tmpfs /tmp`,
   - **tanpa** mount host kecuali direktori kerja kasus yang eksplisit.
3. Kode tak dikenal **tidak pernah** dijalankan langsung di shell distro.
4. `worker/harden-existing.sh` disimpan tapi bukan default; dipakai hanya jika kelak ada distro
   `worker` terpisah.

## Bukti batasan (diuji di sesi ini)

`podman run` di atas image pinned: `RUN-OK`, `RO-OK` (rootfs read-only), `TMPFS-OK` (/tmp),
`C-HIDDEN` (/mnt/c tak terlihat), `NET-BLOCKED` (tanpa jaringan).
Path: `docs/evidence/phase-c-2026-12-14/`.

## Konsekuensi

- Isolasi setara uji boundary `verify-all.sh` lama: host C: tersembunyi dari kontainer meski
  distro bisa melihatnya.
- Sisa risiko: bug kernel/podman (container escape). Kecil untuk rootless, tapi WSL2 tetap bukan
  batas keamanan terhadap host — kalau kelak pekerjaan RE berisiko tinggi jadi rutin, hidupkan
  kembali opsi distro `worker` terpisah (`worker/bootstrap.sh` sudah siap).

## Alternatif yang ditolak

- **Matikan automount/interop di distro bersama**: mematahkan git bridge dan alur harian.
- **Distro `worker` terpisah**: ditolak user untuk sekarang; skrip tetap disiapkan.
