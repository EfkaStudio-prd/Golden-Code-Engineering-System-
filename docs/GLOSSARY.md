# GLOSSARY

Istilah domain saja. Satu kata tepat mengalahkan dua puluh kata kabur.

| Istilah | Definisi | Hindari |
|---|---|---|
| control plane | Sisi Windows: aplikasi GUI/Office dan kredensial host. Tidak lagi menjalankan orkestrasi DSH (sejak 2026-12-15). | "host", "laptop" |
| execution + orch plane | Sisi WSL: OpenCode sebagai orkestrator, sandbox podman, toolchain RE. Yang menjalankan pekerjaan berisiko. | "server", "VM" |
| evidence | Berkas di `docs/evidence/<slug>/` berisi langkah, perintah, hasil, artefak. | "log", "catatan" |
| gate | Titik keputusan dengan artefak wajib (intake, spec, verify, review, ship). | "checklist", "step" |
| ledger | Daftar tool pihak ketiga dengan pin, lisensi, alasan, rollback. Lihat `docs/TOOLS.md`. | "daftar tool" |
| orchestrator | Peran OpenCode (WSL) sejak 2026-12-15: memilih jalur, mendelegasikan, meninjau, mencatat. | "helper", "asisten" |
| pin | Versi eksak, commit, atau digest image. Bukan range, bukan `latest`. | "versi terbaru" |
| plan mode | Mode agent (openCode `plan`): hanya baca, hasilnya rencana yang harus disetujui sebelum eksekusi. | "draft" |
| REA | `rea-agents` 7.1.0, mesin reverse engineering lewat MCP (285 tool). | "rea mcp" (itu perintahnya) |
| worker | Proses/agent di execution plane yang menerima instruksi bertipe dari orchestrator. | "slave", "bot" |
| PASS / FAIL / NOT_RUN | Kata status wajib; PASS hanya dari perintah yang dijalankan di sesi ini. | "ok", "done", "beres" |
