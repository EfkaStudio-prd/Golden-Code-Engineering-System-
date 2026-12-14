# GLOSSARY

Istilah domain saja. Satu kata tepat mengalahkan dua puluh kata kabur.

| Istilah | Definisi | Hindari |
|---|---|---|
| control plane | Sisi Windows: DSH, orkestrasi, memori, review, bukti. Tidak menjalankan kode tak dikenal. | "host", "laptop" |
| execution plane | Sisi WSL: sandbox podman, toolchain RE, agent opencode. Yang menjalankan pekerjaan berisiko. | "server", "VM" |
| evidence | Berkas di `docs/evidence/<slug>/` berisi langkah, perintah, hasil, artefak. | "log", "catatan" |
| gate | Titik keputusan dengan artefak wajib (intake, spec, verify, review, ship). | "checklist", "step" |
| ledger | Daftar tool pihak ketiga dengan pin, lisensi, alasan, rollback. Lihat `docs/TOOLS.md`. | "daftar tool" |
| orchestrator | Peran DSH: memilih jalur, mendelegasikan, meninjau, mencatat. Bukan eksekutor utama. | "helper", "asisten" |
| pin | Versi eksak, commit, atau digest image. Bukan range, bukan `latest`. | "versi terbaru" |
| plan mode | Mode DSH: hanya baca, hasilnya rencana yang harus disetujui sebelum eksekusi. | "draft" |
| REA | `rea-agents` 7.1.0, mesin reverse engineering lewat MCP (285 tool). | "rea mcp" (itu perintahnya) |
| worker | Proses/agent di execution plane yang menerima instruksi bertipe dari orchestrator. | "slave", "bot" |
| PASS / FAIL / NOT_RUN | Kata status wajib; PASS hanya dari perintah yang dijalankan di sesi ini. | "ok", "done", "beres" |
