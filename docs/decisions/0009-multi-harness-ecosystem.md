# 0009 — Ekosistem multi-harness: satu core, adapter per harness

- Status: accepted
- Tanggal: 2026-12-15
- user request: update REA ke latest; jadikan sistem bisa dipakai semua harness
  (opencode, pi, codex, dst.) dengan instalasi 1 perintah copy-paste; deep-dive
  11 repo ekosistem dan pasang yang bermanfaat, datanya masuk repo ini.

## Konteks

Sistem terbukti bekerja sebagai config tunggal lokal: OpenCode (WSL) + 9Router +
EES kit + REA + sandbox Podman, skor audit 94–96/100. Kekurangannya: semua itu
hanya terpasang untuk OpenCode di mesin ini, tidak terpin sebagai satu paket
yang bisa dipasang orang lain ke harness mereka.

## Audit 11 repo (2026-12-15)

| Repo | Lisensi | Pin (HEAD) | Isi | Keputusan |
|---|---|---|---|---|
| github/spec-kit | MIT | `88a1d6ca` | CLI `specify` SDD multi-agent + extensions/presets/bundles | **install CLI** (uv tool, 1.5.0); template jadi referensi proses |
| mattpocock/skills | MIT | `665a2d04` | 26 skill engineering/produktivity komposable | **install-link** semua |
| mattpocock/sandcastle | MIT | `7018896f` | Library TS menjalankan agent di sandbox (podman/bwrap/docker) | **vendor-ref**; runtime ditunda — boundary kita (podman+golden-bridge) sudah jalan, sandcastle kandidat pilot berikutnya |
| obra/superpowers | MIT | `522986da` | Metodologi skill multi-harness (14 skill) | **install plugin resmi** per harness |
| anthropics/skills | Apache-2.0 | `c82f95bc` | Skill resmi Anthropic incl. docx/pdf/pptx/xlsx | **install-link subset** (8) |
| garrytan/gstack | MIT | `a95ff956` | Skill pack agresif + guard destruktif + review panel; setup = bash besar, download Bun terpin checksum, compile tools | **install via setup resmi** per harness (`--host`, `--yes`, `--no-browser`); OpenCode terbukti. Script di-skim sebelum jalan: tidak ada obfuscation, umask 077, checksum Bun diverifikasi |
| wshobson/agents | MIT | `ec7a90c0` | 94 plugin / 199 agents / 186 skills + adapter generator per harness | **install-link subset** developer-essentials (4); arsitektur adapter-nya jadi cetak biru installer kita |
| OthmanAdi/planning-with-files | MIT | `e19a7a10` | Pola plan 3-file + plugin native per host (v3.32.1) | **install-link** skill inti |
| openai/openai-agents-python | MIT | `00133bb9` | SDK framework multi-agent Python | **vendor-ref**; tidak ada kebutuhan runtime sekarang (subagent kita sudah jalan) |
| muratcankoylan/Agent-Skills-for-Context-Engineering | MIT | `9f062cad` | 20 skill context/harness engineering | **install-link** semua |
| RyanAlberts/best-of-Agent-Harnesses | lihat repo | `ad84f6ef` | Katalog 186 harness + 10 check-skills meta-audit | **install-link** 7 check-skills |

REA: npm `latest` = **7.1.0** — sudah terbaru; registrasi opencode di-refresh
(`rea setup --client opencode`), doctor `healthy: true`, 285 tool cocok.

## Keputusan

1. **Satu core, adapter tipis.** Repo ini tetap system of record. Yang per-harness
   hanya: direktori tujuan skill, id klien REA, dan jalur plugin natif
   (Superpowers/gstack punya installer resmi sendiri yang kita panggil, bukan kita tiru).
2. **Vendor di luar repo, pin di dalam repo.** Clone hidup di
   `~/.local/share/golden/vendor`; `vendor/manifest.json` menyimpan SHA penuh.
   Update komponen = naikkan sha di manifest + `tools/install-golden.sh` dalam
   satu commit.
3. **Kurasi, bukan comot semua.** wshobson (186 skill) dan anthropics (19) hanya
   subset terkurasi yang di-link; katalog penuh tetap tersedia lewat installer
   natif masing-masing. Total direktori skill opencode: 103.
4. **Installer adalah bukti.** `tools/install-golden.sh` adalah jalur yang
   benar-benar dijalankan di sesi 2026-12-15 untuk OpenCode (bukan dokumentasi
   aspirasional). Harness lain (codex/claude/pi/cursor/copilot/gemini) terhubung
   lewat adapter yang sama; yang wajib lewat UI marketplace dicetak sebagai
   langkah manual eksplisit, tidak pura-pura otomatis.
5. **Rahasia tidak pernah ikut.** Login/provider/kunci tetap per-mesin; installer
   hanya membawa pin publik + file konfigurasi non-rahasia.

## Konsekuensi

- Biaya konteks naik: katalog skill membesar. Mitigasi: skill bersifat
  progressive-disclosure (hanya nama+deskripsi yang termuat sampai relevan),
  dan check-skills baru justru mengaudit biaya itu.
- Tumpang tindih disiplin (EES vs Superpowers vs mattpocock `tdd`) diterima
  secara sadar: nama berbeda, isi saling melengkapi; bila konflik instruksi
  muncul di praktik, ADR lanjutan yang memutuskan pemenangnya per domain.
- gstack di luar OpenCode masih experimental per harness-nya sendiri; Pi tidak
  didukung gstack sama sekali — dicatat di INSTALL.md, bukan disembunyikan.
- Sandcastle/OpenAI Agents SDK: keputusan ditunda adalah keputusan — dicatat
  agar tidak dibeli dua kali saat execution plane dievaluasi ulang.
