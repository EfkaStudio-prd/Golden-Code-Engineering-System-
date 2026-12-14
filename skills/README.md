# Skills milik sistem ini

Bukan skill vendor. Ini prosedur yang kita tulis sendiri, mengikat ke `AGENTS.md` dan repo ini.

Setiap skill: ≤ 60 baris, punya "kapan dipakai", langkah, dan "bukti keluar".

| Skill | Untuk |
|---|---|
| `re-intake` | memulai kasus reverse engineering: lingkup, legalitas, fixity, lalu REA |
| `craft` | membuat sesuatu dari nol: brief → spec → build → verify |
| `understand` | memahami codebase/binary yang belum dikenal tanpa mengubahnya |
| `cli-wrap` | membungkus tool/API menjadi CLI yang bisa dipakai agent |

## Cara memasang ke DSH

DSH membaca skill dari `~/.agents/skills/<nama>/SKILL.md` (dan rantai proyek). Repo ini adalah
sumbernya; pemasangan dilakukan dengan menyalin atau membuat junction, bukan menulis dua kali.

```powershell
# contoh: pasang satu skill
New-Item -ItemType Junction -Path "$env:USERPROFILE\.agents\skills\re-intake" `
  -Target "C:\Users\Pongo\Documents\Golden-Code-Engineering-System\skills\re-intake"
```

Catat setiap pemasangan di `docs/STATE.md` supaya tidak ada drift.
