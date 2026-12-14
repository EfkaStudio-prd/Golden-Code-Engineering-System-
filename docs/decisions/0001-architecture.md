# 0001 — DSH sebagai orchestrator, WSL sebagai execution plane

- Status: accepted
- Tanggal: 2026-12-14
- Konteks: satu mesin, dua dunia. Windows punya DSH, GUI, Office, kredensial. WSL punya podman
  rootless, Ghidra/JADX/rizin/capa, CUDA, dan opencode+EES yang sudah teruji. Pekerjaan yang akan
  sering dilakukan adalah reverse engineering, decompile, dan build/test.

## Keputusan

1. **DSH di Windows adalah orchestrator**, bukan eksekutor utama. Ia merencanakan, mendelegasikan,
   meninjau, dan menulis bukti.
2. **WSL adalah execution plane.** Semua eksekusi kode tak dikenal, build, test, dan RE terjadi di
   sana; yang paling berisiko di dalam container podman dengan image pinned.
3. **Repo ini adalah system of record.** Aturan di `AGENTS.md`, status di `docs/STATE.md`,
   keputusan di `docs/decisions/`, bukti di `docs/evidence/`.
4. **Tidak memasang Docker Desktop di Windows.** DSH sudah punya sandbox ACL untuk boundary file,
   dan WSL sudah punya podman rootless. Docker Desktop tetap berjalan di atas WSL2 dan menambah
   lapisan serta lisensi tanpa menambah isolasi.
5. **Kredensial tidak menyeberang.** SSH key dan token tinggal di satu sisi; git dijalankan dari
   WSL lewat `tools/gitw.ps1`.

## Konsekuensi

- Butuh jembatan bertipe antara dua plane (target: MCP server di WSL). Sementara: `wsl -e bash -lc`.
- WSL2 **bukan** batas keamanan terhadap host: `/mnt/c` harus dimatikan atau read-only, dan interop
  dimatikan, di distro worker.
- Dua package manager dan dua versi tool harus dicatat di `docs/TOOLS.md`; drift harus terdeteksi
  oleh `doctor` (belum dibuat).

## Alternatif yang ditolak

- **Docker Desktop di Windows**: lisensi, lapisan tambahan, tetap di atas WSL2.
- **Semua di Windows**: tidak ada isolasi proses/jaringan, toolchain RE Linux hilang.
- **Semua di WSL**: kehilangan GUI/Office/kredensial Windows, dan WSL tetap bukan batas keamanan.
