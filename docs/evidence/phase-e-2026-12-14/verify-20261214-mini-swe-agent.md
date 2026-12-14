# Verify — mini-swe-agent subagent — 2026-12-14

Lingkungan: WSL Ubuntu-24.04, Python 3.12.3 + uv 0.13.13, mini-swe-agent 2.4.6.

| Langkah | Perintah | Hasil | Potongan output | Artefak |
|---|---|---|---|---|
| Jaringan WSL→9Router | `curl 127.0.0.1:20128/v1/models` | PASS | `HTTP 200`, 190 model live | — |
| Install | `uv tool install mini-swe-agent` | PASS | `Installed 4 executables: mini, mini-e, mini-extra, mini-swe-agent` | — |
| Kredensial | `WSLENV=ROUTERKU_API_KEY/u` + user env registry | PASS | `dari WSL: SET(35 chars)`; tanpa file key di WSL | — |
| Task 1 | `mini-run.sh /tmp/mini-work "Create ok.txt …"` | PASS | file berisi `BRIDGE-MINI-OK` | `/tmp/mini-work/ok.txt` |
| Task 2 | `mini-run.sh … "Append CONFIRMED …"` | PASS | exit 0; file `BRIDGE-MINI-OKCONFIRMED` | file yang sama |

## Catatan

- Noise `Aborted.` pada output transkrip mini di non-tty tidak memengaruhi hasil: exit code 0 dan
  file berubah sesuai task.
- Wrapper: `worker/mini/mini-run.sh`; model default alias `coding` via 9Router.
- `mini --version` → 2.4.6 (pin di docs/TOOLS.md).
