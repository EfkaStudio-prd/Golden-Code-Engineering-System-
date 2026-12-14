#!/usr/bin/env node
// Self-test client for golden-bridge server.mjs: initialize → tools/list → tools/call × 2.
// Usage: node test-client.mjs [path/to/server.mjs] — exits 0 on PASS, 1 on FAIL.
import { spawn } from "node:child_process";

const S = process.argv[2] || "/mnt/c/Users/Pongo/Documents/Golden-Code-Engineering-System/worker/golden-bridge/server.mjs";
const NODE = "/home/efka/.local/bin/node";
const p = spawn(NODE, [S]);

let buf = "", nid = 0;
const pending = new Map();
p.stdout.on("data", (d) => {
  buf += d;
  let i;
  while ((i = buf.indexOf("\n")) >= 0) {
    const l = buf.slice(0, i).trim();
    buf = buf.slice(i + 1);
    if (!l) continue;
    const m = JSON.parse(l);
    const r = pending.get(m.id);
    if (r) { pending.delete(m.id); r(m); }
  }
});
p.stderr.on("data", (d) => process.stderr.write("[server-stderr] " + d));
const req = (method, params) =>
  new Promise((res) => {
    const id = ++nid;
    pending.set(id, res);
    p.stdin.write(JSON.stringify({ jsonrpc: "2.0", id, method, params }) + "\n");
  });

const init = await req("initialize", { protocolVersion: "2025-11-25", capabilities: {}, clientInfo: { name: "selftest", version: "0" } });
console.log("init:", init.result?.serverInfo?.name, "proto", init.result?.protocolVersion);
p.stdin.write(JSON.stringify({ jsonrpc: "2.0", method: "notifications/initialized" }) + "\n");

const list = await req("tools/list", {});
console.log("tools:", (list.result?.tools || []).map((t) => t.name).join(","));

const a = await req("tools/call", { name: "sandbox_run", arguments: { command: "echo BRIDGE-OK; touch /etc/x 2>&1 | head -1" } });
console.log("sandbox_run:", (a.result?.content?.[0]?.text || "").trim().split("\n").join(" | "));

const b = await req("tools/call", { name: "rea_status", arguments: {} });
console.log("rea_status[0]:", (b.result?.content?.[0]?.text || "").split("\n")[0]);

p.kill();
const t1 = init.result?.serverInfo?.name === "golden-bridge";
const t2 = (list.result?.tools || []).length === 3;
const t3 = (a.result?.content?.[0]?.text || "").includes("BRIDGE-OK");
const t4 = (a.result?.content?.[0]?.text || "").includes("Read-only file system");
const t5 = /rea@\d/.test(b.result?.content?.[0]?.text || "");
console.log("checks:", { t1_init: t1, t2_tools: t2, t3_run: t3, t4_ro: t4, t5_rea: t5 });
const ok = t1 && t2 && t3 && t4 && t5;
console.log(ok ? "SELF-TEST PASS" : "SELF-TEST FAIL");
process.exit(ok ? 0 : 1);
