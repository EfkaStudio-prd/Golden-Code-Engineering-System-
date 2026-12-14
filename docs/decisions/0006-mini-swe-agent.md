# 0006 — mini-swe-agent sebagai subagent WSL

- Status: accepted
- Tanggal: 2026-12-14
- Konteks: user minta agent di WSL untuk testing CI/CD, fix bug, dan kerja GitHub — sebagai
  subagent orchestrator, dengan repo EES sebagai rujukan pola.

## Keputusan

1. **`mini-swe-agent` 2.4.6** (`uv tool install mini-swe-agent`) adalah subagent eksekusi di WSL.
   Alasan: ~satu proses + shell, tanpa UI, `--yolo` headless, kuat di SWE-bench, MIT — pas untuk
   loop "test → fix → retest" di repo terpercaya.
2. **Pintu masuk**: `worker/mini/mini-run.sh <workdir> "<task>" [model-alias]` — dipanggil DSH lewat
   `wsl.exe` + `WSLENV=ROUTERKU_API_KEY/u`.
3. **Kredensial tanpa salinan**: key 9Router tetap di Windows user env; diturunkan per proses via
   `WSLENV` (u-suffix = user env). Tidak ada key di disk WSL — sesuai AGENTS.md.
4. **Model**: `openai/<alias>` → `OPENAI_API_BASE=http://127.0.0.1:20128/v1` (9Router; WSL reach
   localhost karena networking mirrored — terverifikasi HTTP 200). Default alias: `coding`.
5. **Batas**: mini berjalan di shell WSL biasa (bukan sandbox) → hanya untuk **repo terpercaya**.
   Kode tak dikenal tetap lewat `mcp__golden__sandbox_run` (ADR 0004).

## Pembagian kerja agent

| Kebutuhan | Alat |
|---|---|
| Fix bug, test/CI-CD loop di repo | `mini-run.sh` (mini-swe-agent) |
| Kerja dengan gerbang EES (craft/re) | `opencode` + kit EES (tetap terpasang) |
| Review/analisis paralel, ringkas | subagent DSH native (`subagent`, `subagent_fork`) |
| Kode tak dikenal / RE | `mcp__golden__sandbox_run` + REA |

## Alternatif yang ditolak

- **openhands**: berat, perlu container runtime sendiri — mini sudah menutup 90% kebutuhan dengan
  1% kompleksitas.
- **aider**: pasangan git yang bagus, tapi interaktif, bukan loop agentik headless.
- **Mengganti opencode total**: tidak — opencode+EES tetap untuk gerbang G/R/C; mini untuk loop
  cepat. Nanti kalau mini terbukti dipakai setiap hari, baru evaluasi menggeser opencode.

## EES rujukan yang layak dipinjam (belum dikerjakan)

`playbooks/`, `prompts/`, `teams/`, `bench/` dari repo EES 2.0.0-rc.1 — pola prompt-team dan
benchmark; akan diadopsi bertahap ke `skills/` saat ada kebutuhan nyata.
