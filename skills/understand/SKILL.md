---
name: understand
description: Pahami codebase, sistem, atau biner yang belum dikenal tanpa mengubahnya — arsitektur, alur data, titik risiko, dan perubahan pertama yang aman. Gunakan saat user bertanya "ini cara kerjanya bagaimana" atau menyerahkan repo warisan.
---

# Understand

Baca saja. Tidak ada edit di tahap ini.

## 1. Peta kasar (≤ 20 menit)

- Titik masuk: manifest, entry point, perintah di README, `Makefile`/`package.json`/`pyproject`.
- Struktur: direktori tingkat atas, ukuran, apa yang tampak inti vs sampingan.
- Cara menjalankan: cari perintah yang ada, jangan baca seluruh kode.

## 2. Alur

- Telusuri satu alur nyata dari input ke output, bukan semua alur.
- Tandai batas: IO, jaringan, penyimpanan, autentikasi, proses eksternal.
- Sketsa diagram teks; jangan membuat diagram hiasan.

## 3. Risiko

Daftar singkat: apa yang paling mudah dirusak, apa yang tidak ada tesnya, apa yang tampak
disembunyikan (dynamic require, eval, download saat runtime, akses jaringan tersembunyi).

## 4. Untuk biner/APK

Pakai execution plane + REA. Statis dulu; runtime hanya bila perlu dan disetujui.
Lihat `skills/re-intake` untuk disiplin lingkup dan bukti.

## Bukti keluar

Satu halaman: peta, alur, risiko, dan **perubahan pertama yang aman** beserta alasannya.
