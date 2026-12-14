#!/usr/bin/env bash
set -euo pipefail
# HATI-HATI (ADR 0004): skrip ini JANGAN dijalankan di distro bersama sekarang —
# automount off mematahkan git bridge (repo di C:, SSH key hanya di WSL), dan
# ini juga distro harian user. Isolasi kode tak dikenal = container podman
# (--network none --read-only --tmpfs /tmp, image pinned).
# Skrip ini hanya relevan bila kelak ada distro `worker` terpisah.
# Hardening Ubuntu-24.04 untuk execution plane (worker)
# Ini distro yang sama dengan distro utama — jadi automount/interop dimatikan

echo "=== Hardening Ubuntu-24.04 ==="

# 1. Automount off
if ! grep -q '^\[automount\]' /etc/wsl.conf 2>/dev/null; then
  echo '[automount]' | sudo tee -a /etc/wsl.conf
  echo 'enabled = false' | sudo tee -a /etc/wsl.conf
fi

# 2. Interop off
if ! grep -q '^\[interop\]' /etc/wsl.conf 2>/dev/null; then
  echo '[interop]' | sudo tee -a /etc/wsl.conf
  echo 'enabled = false' | sudo tee -a /etc/wsl.conf
  echo 'appendWindowsPath = false' | sudo tee -a /etc/wsl.conf
fi

echo "wsl.conf:"
cat /etc/wsl.conf

# 3. Sudo tanpa NOPASSWD
if ! sudo grep -q '^%sudo' /etc/sudoers.d/nopasswd 2>/dev/null; then
  echo '%sudo ALL=(ALL) NOPASSWD:ALL' | sudo tee /etc/sudoers.d/nopasswd
  sudo chmod 440 /etc/sudoers.d/nopasswd
fi

# 4. Install podman
echo "=== Install podman ==="
sudo apt-get update -qq
sudo apt-get install -y -qq podman iptables uidmap

# 5. Install REA
echo "=== Install REA ==="
npm install -g --prefix /home/efka/.local rea-agents@latest

echo "=== Verifikasi ==="
rea --version | head -1
podman --version
podman info --format '{{.Host.Security.Rootless}}' 2>/dev/null || echo "rootless: unknown"

echo "=== Done ==="
echo "Shutdown WSL untuk apply: wsl --shutdown"
echo "Login ulang dan test: rea mcp doctor"
