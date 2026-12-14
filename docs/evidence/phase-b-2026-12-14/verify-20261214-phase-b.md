# Verify — Phase B: global rules + skills — 2026-12-14

Lingkungan: Windows 11 Pro, sesi DSH yang sama (tanpa restart).

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| Tulis aturan global | `write ~/.dsh/AGENTS.md` | PASS | file 4.0 KB, 90 baris | `~/.dsh/AGENTS.md` |
| Aturan termuat di sesi berjalan | bukti: system-reminder menyuntikkan isi AGENTS.md ke konteks | PASS | isi file muncul sebagai "Instructions from: ~/.dsh/AGENTS.md" | transkrip sesi |
| Pasang skill `re-intake` | `New-Item -ItemType Junction` | PASS | `-> ...\skills\re-intake` | junction |
| Pasang skill `craft` | idem | PASS | `-> ...\skills\craft` | junction |
| Pasang skill `understand` | idem | PASS | `-> ...\skills\understand` | junction |
| Pasang skill `cli-wrap` | idem | PASS | `-> ...\skills\cli-wrap` | junction |
| Verifikasi isi | `Test-Path <junction>\SKILL.md` | PASS | 4/4 terbaca, 1259–1837 byte, frontmatter valid | — |
| Jumlah skill | hitung direktori `~/.agents/skills` | PASS | 61 → **65** | — |
| Skill dikenali DSH | katalog skill sesi diperbarui otomatis | PASS | `re-intake`, `craft`, `understand`, `cli-wrap` muncul di katalog | transkrip sesi |

## Catatan

- Junction dipakai, bukan salinan: satu sumber kebenaran di repo, tidak ada drift.
- `~/.agents/skills` milik Windows berbeda dari `/home/efka/.agents/skills` di WSL; hanya yang
  Windows yang relevan untuk DSH.
- Tidak perlu restart DSH; watcher `skill-filesystem` menangkap perubahan.

## Kesimpulan

Lapisan aturan dan skill aktif dan bisa diverifikasi dari katalog sesi, bukan dari asumsi.
