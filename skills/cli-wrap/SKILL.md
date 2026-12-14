---
name: cli-wrap
description: Bungkus tool, API, atau alur manual menjadi CLI yang bisa dipanggil agent — dengan output terstruktur, exit code benar, dan batas aman. Gunakan saat user minta "jadikan perintah", "otomatiskan ini", atau saat sebuah tool perlu dipakai berulang oleh agent.
---

# CLI wrap

Agent memakai CLI lebih andal daripada menebak UI. Bungkus sekali, pakai berkali-kali.

## Aturan bentuk

- `--help` yang jujur: tiap flag, contoh, dan efek samping.
- `--json` untuk output mesin; teks biasa untuk manusia. Default: manusia.
- Exit code: `0` sukses, `1` gagal terduga, `2` salah pakai. Jangan 0 untuk kegagalan parsial.
- Tidak ada prompt interaktif. Input lewat flag, file, atau stdin.
- Batas waktu dan ukuran output eksplisit; jangan pernah mencetak tanpa batas.
- Destruktif: `--yes` wajib, dan cetak apa yang akan dihapus sebelum melakukannya.

## Langkah

1. Daftar operasi nyata yang dibutuhkan (bukan semua kemungkinan API).
2. Tentukan bentuk input dan output untuk tiap operasi.
3. Tulis tes untuk tiga hal: sukses, gagal terduga, salah pakai.
4. Dokumentasikan di `docs/TOOLS.md` bila tool ini akan dipakai lintas sesi.

## Bukti keluar

`--help` yang akurat, tiga tes lulus, contoh pemakaian nyata, dan catatan di TOOLS.md.
