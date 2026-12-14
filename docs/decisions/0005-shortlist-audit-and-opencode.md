# 0005 — Hasil audit plugin shortlist & jalur opencode

- Status: accepted
- Tanggal: 2026-12-14
- Konteks: melanjutkan ADR 0002 — audit dua kandidat berikutnya dan klarifikasi upgrade opencode.

## Hasil audit

| Kandidat | Bukti | Verdict |
|---|---|---|
| `mksglu/context-mode` | ADR 0003: manifest + source (25.7k baris TS) bersih; MCP server mode saja | **PASS dengan batasan — ditunda** sampai masalah konteks nyata muncul (YAGNI; golden-bridge sudah menutup kebutuhan jembatan) |
| `garrytan/gstack` | MIT, aktif, tanpa lifecycle script; `spawn` hanya untuk git; `fetch` untuk engine download. Tapi: bukan plugin DSH (`dsh: false` di manifest) — "agent brain" mandiri (AGENTS.md/CLAUDE.md/gbrain sync) | **Jangan dipasang — referensi pola**. Ambil ide *destructive-command guard* bila kelak perlu |
| `030611/dsh-verification-receipt` | API: ada (MIT, 4⭐); `git clone` https **gagal** — source tak terbaca | **NOT_RUN, tunda**. Gagal kriteria intake #1 (source dapat dibaca) |
| `opencode` upgrade | Jalur resmi `opencode upgrade` tersedia; jawabannya: **2.5.1 sudah terbaru** (method curl, "already installed"). Paket npm `opencode-ai@1.19.6` memang lini v1 — bukan untuk kita | **Selesai — tidak ada aksi** |
| EES kit pasca-audit | `ees doctor` 13 PASS / 1 WARN / 0 FAIL; kit 2.0.0-rc.1 utuh | — |

## Keputusan

1. **Nol plugin komunitas terpasang saat ini.** Batas ≤5 (ADR 0002) tetap; daftar aktif kosong =
   state paling bersih. Semua nilai praktisnya (jembatan, sandbox, bukti) sudah kita miliki sendiri
   lewat golden-bridge + skills + STATE.
2. `context-mode` kembali masuk daftar kandidat **hanya** saat: output tool besar benar-benar
   mengganggu konteks dalam kerja harian.
3. Upgrade opencode cukup lewat `opencode upgrade` bawaan; npm `opencode-ai` diabaikan (lini v1).
