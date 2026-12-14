#!/usr/bin/env node
// golden-bridge — minimal MCP stdio server (zero deps). Runs in WSL, exposes WSL tools to DSH.
// Tools: sandbox_run (podman pinned, network none, RO rootfs), verify (WSL login shell, capped),
// rea_status (REA health). Protocol: MCP stdio = newline-delimited JSON-RPC 2.0.
// Log noise goes to stderr ONLY — stdout is the transport.
import { spawn } from "node:child_process";

const HOME = "/home/efka";
const REPO = "/mnt/c/Users/Pongo/Documents/Golden-Code-Engineering-System";
const SANDBOX = `${REPO}/worker/sandbox-run.sh`;
const OUT_CAP = 200_000;
const KNOWN = new Set(["2024-11-05", "2025-03-26", "2025-06-18", "2025-11-25"]);

const TOOLS = [
  {
    name: "sandbox_run",
    description:
      "Run a shell command inside the pinned alpine container in WSL (network none, read-only rootfs, tmpfs /tmp, optional read-only work dir at /work). Use for untrusted or reverse-engineering workloads.",
    inputSchema: {
      type: "object",
      properties: {
        command: { type: "string", description: "Script passed to `sh -c` inside the container." },
        work_dir: { type: "string", description: "Optional host dir mounted READ-ONLY at /work." },
        timeout_sec: { type: "number", default: 120, maximum: 1800 },
      },
      required: ["command"],
    },
  },
  {
    name: "verify",
    description:
      "Run a command in the WSL login shell (NOT sandboxed; /mnt/c is visible). For project builds/tests on trusted code. Timeout capped at 1800s.",
    inputSchema: {
      type: "object",
      properties: {
        command: { type: "string" },
        timeout_sec: { type: "number", default: 120, maximum: 1800 },
      },
      required: ["command"],
    },
  },
  {
    name: "rea_status",
    description: "REA MCP health check: version plus tail of `rea mcp doctor`.",
    inputSchema: { type: "object", properties: {} },
  },
];

function run(cmd, args, timeoutMs) {
  return new Promise((res) => {
    const p = spawn(cmd, args, { cwd: HOME });
    let out = "", err = "", done = false;
    const cap = (s) => (s.length > OUT_CAP ? s.slice(0, OUT_CAP) + "…[truncated]" : s);
    const finish = (r) => { if (!done) { done = true; clearTimeout(t); res(r); } };
    const t = setTimeout(() => {
      p.kill("SIGKILL");
      finish({ code: 124, out: cap(out), err: cap(err) + `\n[timeout after ${timeoutMs} ms]` });
    }, timeoutMs);
    p.stdout.on("data", (d) => (out += d));
    p.stderr.on("data", (d) => (err += d));
    p.on("error", (e) => finish({ code: 127, out: "", err: String(e) }));
    p.on("close", (c) => finish({ code: c ?? 0, out: cap(out), err: cap(err) }));
  });
}

async function callTool(name, a) {
  const t = Math.min(Number(a?.timeout_sec || 120), 1800) * 1000;
  if (name === "sandbox_run") {
    const args = ["bash", SANDBOX];
    if (a.work_dir) args.push("--work", a.work_dir);
    args.push("sh", "-c", String(a.command));
    return run(args[0], args.slice(1), t);
  }
  if (name === "verify") return run("/bin/bash", ["-lc", String(a.command)], t);
  if (name === "rea_status")
    return run("/bin/bash", ["-lc", "rea --version && rea mcp doctor 2>&1 | tail -15"], 300_000);
  return { code: 127, out: "", err: "unknown tool: " + name };
}

let buf = "";
process.stdin.setEncoding("utf8");
process.stdin.on("data", (d) => {
  buf += d;
  let i;
  while ((i = buf.indexOf("\n")) >= 0) {
    const line = buf.slice(0, i).trim();
    buf = buf.slice(i + 1);
    if (line) void handle(line);
  }
});
process.stdin.on("end", () => process.exit(0));
process.on("SIGTERM", () => process.exit(0));

const send = (m) => process.stdout.write(JSON.stringify(m) + "\n");

async function handle(line) {
  let m;
  try { m = JSON.parse(line); } catch { process.stderr.write("golden-bridge: bad json line\n"); return; }
  if (m.id === undefined) return; // notification — no reply
  const r = { jsonrpc: "2.0", id: m.id };
  try {
    if (m.method === "initialize") {
      r.result = {
        protocolVersion: KNOWN.has(m.params?.protocolVersion) ? m.params.protocolVersion : "2025-11-25",
        capabilities: { tools: {} },
        serverInfo: { name: "golden-bridge", version: "1.0.0" },
      };
    } else if (m.method === "tools/list") {
      r.result = { tools: TOOLS };
    } else if (m.method === "tools/call") {
      const { code, out, err } = await callTool(m.params.name, m.params.arguments || {});
      r.result = {
        content: [{ type: "text", text: (out || "") + (err ? "\n[stderr]\n" + err : "") }],
        isError: code !== 0,
      };
    } else {
      r.error = { code: -32601, message: "unknown method: " + m.method };
    }
  } catch (e) {
    r.error = { code: -32603, message: String(e) };
  }
  send(r);
}
