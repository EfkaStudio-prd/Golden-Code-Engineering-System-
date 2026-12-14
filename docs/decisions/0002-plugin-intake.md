# 0002 — Intake plugin komunitas

- Status: proposed
- Tanggal: 2026-12-14
- Konteks: user menyebut belasan repo komunitas DSH. Daftar `awesome-dsh-plugin` berisi ribuan
  entri; memasang berdasarkan popularitas adalah cara tercepat mendapat supply-chain incident.

## Aturan

Satu plugin masuk hanya bila **semua** benar:

1. Repo publik, ada source yang bisa dibaca (bukan binary blob), lisensi jelas.
2. Aktif: commit dalam 90 hari terakhir.
3. Tidak menjalankan kode jarak jauh saat startup; tidak butuh kredensial yang tidak perlu.
4. Ada cara rollback yang jelas (hapus bundle, pulihkan config).
5. Dicatat di `docs/TOOLS.md`: repo, commit, lisensi, alasan, hasil baca source, biaya konteks.

Batas: maksimal **5** plugin komunitas aktif. Lebih dari itu, biaya perawatan melebihi manfaat.

## Shortlist awal (belum disetujui)

| Repo | Kegunaan | Status |
|---|---|---|
| `mksglu/context-mode` | menjaga output tool besar keluar dari konteks | perlu baca source |
| `030611/dsh-verification-receipt` | bukti verifikasi per perubahan | perlu baca source |
| `00080000/dsh-project-memory` | memori proyek lintas sesi | kemungkinan duplikat dengan `docs/STATE.md` |
| `0sparrow0/dsh-protect-files` | proteksi file | kemungkinan duplikat dengan sandbox/AGENTS.md |

## Keputusan

Belum ada yang dipasang. Audit satu per satu, mulai dari yang paling dekat dengan kebutuhan
"evidence" dan "context efficiency".
