# Verify — golden-bridge MCP server — 2026-12-14

Lingkungan: DSH desktop → bundle `@local/golden-bridge-mcp` → `wsl.exe -e node server.mjs` → WSL.
Semua perintah dijalankan di sesi ini.

## Komponen

| File | Peran |
|---|---|
| `worker/golden-bridge/server.mjs` | MCP stdio server zero-deps (JSON-RPC line-delimited), 3 tool |
| `worker/golden-bridge/test-client.mjs` | self-test client: initialize → tools/list → tools/call ×2 |
| `dsh-bundles/golden-bridge/{package.json,cordis.patch.yml}` | config-only bundle: insert `@deepseek-ai/dsh-mcp-client`, `transport: stdio`, `command: wsl.exe`, `serverName: golden` |

## Hasil

| Langkah | Perintah/Tool | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| Self-test protokol | `node test-client.mjs` (WSL) | PASS | `init: golden-bridge proto 2025-11-25`; `tools: sandbox_run,verify,rea_status`; 5/5 checks; `SELF-TEST PASS` | — |
| Install bundle | `plugin_manager install_bundle file:…golden-bridge` | PASS | `application: "applied"` (tanpa restart) | log pnpm di profil |
| Server terdaftar | list server MCP | PASS | server `golden` muncul di sesi | system reminder sesi |
| Tool `rea_status` dari DSH | `mcp__golden__rea_status` | PASS | `rea@7.1.0`; 285 tool; digest `a9abf2e3…` cocok | output tool call |
| Tool `sandbox_run` dari DSH | `mcp__golden__sandbox_run` | PASS | `SANDBOX-VIA-DSH`; `touch /etc/x` → `Read-only file system`; `ls /mnt/c` → `No such file`; `NET-BLOCKED` | output tool call |

## Kesimpulan

Fase D selesai: DSH kini punya tool bertipe langsung ke execution plane —
`mcp__golden__sandbox_run` (sandbox podman), `mcp__golden__verify` (WSL shell, capped),
`mcp__golden__rea_status` (kesehatan REA). Batasan container terverifikasi dari jalur penuh.
