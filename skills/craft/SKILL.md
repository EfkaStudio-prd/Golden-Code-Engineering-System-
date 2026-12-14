---
name: craft
description: Buat sesuatu dari nol atau ubah yang sudah ada — aplikasi, skrip, alat, dokumen — dengan brief, spec, build bertahap, dan verifikasi. Gunakan saat user minta "buatkan", "tambahkan", "perbaiki jadi", atau "ubah perilakunya".
---

# Craft

## 1. Brief (satu halaman)

Problem, pengguna, hasil yang diinginkan, batasan, non-goal, pertanyaan terbuka. Simpan di
`docs/specs/<slug>/brief.md`. Jangan menulis kode sebelum bagian "hasil" bisa diuji.

## 2. Spec

Kriteria penerimaan yang **bisa diuji** — bukan "harus bagus", tapi "menampilkan X saat Y".
Simpan `docs/specs/<slug>/spec.md`. Satu kriteria = satu cek.

## 3. Rencana

Potong menjadi irisan vertikal: tiap irisan menyentuh semua lapisan dan bisa didemokan.
`docs/specs/<slug>/tasks.md` dengan status NOT_RUN / FAIL / PASS + path bukti.

## 4. Build

- Satu irisan pada satu waktu. Tes dulu, lihat gagal, lalu buat lulus, lalu rapikan.
- Jangan menambah opsi, abstraksi, atau fitur yang tidak diminta kriteria.
- Untuk setiap parser/konverter: daftar bentuk yang diizinkan format, uji satu per bentuk,
  plus satu input rusak. Contoh yang dilaporkan saja tidak cukup.
- Install, push, rilis, dan tindakan ireversibel: hanya bila user meminta eksplisit.

## 5. Verify

Jalankan berurutan, berhenti di kegagalan pertama: format → lint → typecheck → test → build →
jalankan aplikasinya. Simpan bukti di `docs/evidence/<slug>/`.

## 6. Selesai

- Setiap kriteria punya cek yang lulus.
- Bukti tersimpan.
- `docs/STATE.md` diperbarui.
- Diff non-trivial ditinjau di konteks bersih (`subagent_fork` atau agent peer).
