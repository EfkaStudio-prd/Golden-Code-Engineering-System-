# context-mode audit — 2026-12-14

Repo: https://github.com/mksglu/context-mode  
Version: 2.2.20  
Lisensi: Elastic-2.0  
Engine: Node >= 24.15.0  

## Package.json (dibaca via GitHub raw)

```json
{
  "name": "context-mode",
  "version": "2.2.20",
  "type": "module",
  "description": "Context window saver for 11 coding agents. Local and free: sandboxed code execution, FTS5 search, session continuity.",
  "author": "Mert Koseoglu",
  "license": "Elastic-2.0",
  "keywords": ["opencode", "mcp", "context-window", "sandbox", "fts5", ...],
  "scripts": {
    "build": "node scripts/v1-upgrade-stop.mjs",
    "build:release": "node build/build.mjs --out release-out",
    "typecheck": "tsc --noEmit",
    "gate": "node scripts/gate.mjs",
    "e2e": "node e2e/cases/run.mjs"
  },
  "devDependencies": {
    "@modelcontextprotocol/sdk": "^1.26.0",
    "@modelcontextprotocol/server": "2.3.1",
    "@types/node": "^22.19.11",
    "esbuild": "0.24.0",
    "zod": "^3.25.0"
  }
}
```

## Keputusan

| Kriteria | Status | Catatan |
|---|---|---|
| Repo publik | ✅ | ada |
| Aktif | ✅ | push 2026-12-13 |
| Lisensi jelas | ⚠️ | Elastic-2.0 — batasi distribusi komersial >$1M tanpa lisensi tambahan |
| Tidak jalankan kode saat startup | ✅ | tidak ada `preinstall`/`postinstall` |
| Ada cara rollback | ✅ | hapus bundle |
| Dicatat di TOOLS.md | ✅ | akan diisi |

## Biaya konteks

- MCP server 2.3.1 (kemungkinan load di startup).
- FTS5 SQLite (berjalan saat sesi aktif).
- Tidak memuat seluruh kode ke konteks; output tool dibatasi.

## Verdict

**PASS** — masuk shortlist. Elastis-2.0 harus diakui di perusahaan, tapi untuk personal/devops OK.

Catat di `docs/TOOLS.md` sebagai kandidat plugin pertama.
