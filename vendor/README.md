# vendor/

Pin dan keputusan ada di repo ini (`manifest.json`); clone-nya **di luar repo** di
`~/.local/share/golden/vendor/` (dapat di-override dengan env `GOLDEN_VENDOR`).

Kenapa tidak di-vendor ke dalam repo: total clone ±345 MB dan repo ini harus tetap
ringan untuk di-clone siapa pun. Installer (`tools/install-golden.sh`) meng-clone
persis SHA di manifest, jadi hasil instalasi deterministik dan bisa diaudit ulang.

Update satu komponen: naikkan `sha` di `manifest.json` **dan** daftar `clone_pin` di
`tools/install-golden.sh` pada commit yang sama, jalankan installer, lalu catat di
`docs/TOOLS.md`.
