# Evidence

Satu direktori per tugas: `docs/evidence/<slug>/`.

## Isi wajib

`verify-<YYYYMMDD-HHMM>.md` (atau `.json`) dengan tabel:

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| format | `prettier --check .` | PASS | `All matched files use Prettier code style` | — |
| test | `npm test` | FAIL | `1 failing: parser rejects empty input` | `test.log` |

## Aturan

- **PASS hanya dari perintah yang dijalankan di sesi ini.** Membaca kode bukan bukti.
- Langkah yang tidak punya perintah → `NOT_RUN`, bukan dilewati diam-diam.
- Sertakan path artefak (log, screenshot, hash) di kolom terakhir.
- Untuk bug: contoh yang dilaporkan tidak cukup. Uji minimal tiga input sekeluarga dan
  cantumkan semuanya.
- Sebutkan lingkungan: Windows atau WSL, dan apakah berjalan di sandbox.
