# Golden Code Engineering System

Sistem kerja tunggal dengan **OpenCode (WSL) sebagai orchestrator** dan execution plane yang sama.
Repositori ini adalah **system of record**: aturan, skill, konfigurasi, keputusan, dan bukti —
semuanya versioned. DSH pernah menjadi orchestrator sampai 2026-12-15, lalu di-uninstall atas
permintaan user (lihat `docs/decisions/0008`).

## Empat kemampuan inti

| Kemampuan | Mesin utama | Di mana dijalankan |
|---|---|---|
| **Reverse Engineering Anything** | REA 7.1.0 (285 MCP tool) + Ghidra/JADX/rizin/capa | WSL |
| **Craft Anything** | OpenCode + workflow/subagent + EES craft track | WSL |
| **Understand Anything** | reading + leatoken-like code intel + REA static | WSL / Windows |
| **CLI Anything** | wrapper skill: dokumentasi → perintah → verifikasi | keduanya |

## Arsitektur

```
WSL (orchestration + execution plane)
OpenCode: rencana, review, bukti ──► podman sandbox / REA MCP / mini-swe-agent
memori, AGENTS.md, STATE             Ghidra, JADX, rizin, capa, kaitai
```

Aturan pembatasnya ada di [AGENTS.md](AGENTS.md).

## Struktur

```
AGENTS.md              aturan operasional (dibaca agent setiap sesi)
docs/STATE.md          status + "Now" + 3 aksi berikutnya
docs/GLOSSARY.md       istilah domain
docs/decisions/        ADR
docs/evidence/         bukti per tugas
docs/handoffs/         serah terima antar sesi
skills/                skill milik sistem ini (bukan vendor)
configs/               config opencode (patch profil DSH lama diarsipkan di evidence)
tools/                 pembungkus: git lewat WSL, wsl run, doctor
worker/                bootstrap execution plane (distro + sandbox)
```

## Mulai

```powershell
# git lewat WSL (SSH key ada di WSL)
pwsh tools/gitw.ps1 status
pwsh tools/gitw.ps1 pull

# jalankan perintah di WSL dari Windows
pwsh tools/wsl.ps1 "rea --version"
```

## Prinsip

1. **Satu sumber kebenaran.** Aturan hidup di `AGENTS.md`, status di `docs/STATE.md`. Tidak diduplikasi.
2. **Fail-closed.** Kalau pengaman tidak bisa jalan, blokir.
3. **Bukti sebelum klaim.** PASS hanya dari perintah yang dijalankan di sesi ini.
4. **Pin semuanya.** Versi tool, digest image, commit skill.
5. **Jangan jalankan kode tak dikenal di host Windows.**
