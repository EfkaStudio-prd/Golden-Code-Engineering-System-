#!/usr/bin/env bash
set -euo pipefail
# Bootstrap worker distro: isolated from main Ubuntu
# Usage: ./bootstrap-worker.sh <distro-name>

DISTRO="${1:-worker}"
echo "Creating worker distro: $DISTRO"

if wsl -l -v | grep -qi "^$DISTRO"; then
  echo "Distro $DISTRO already exists. Unregister to recreate."
  exit 1
fi

# Export default Ubuntu, then re-import with new name
TMP=$(mktemp -d)
trap 'rm -rf "$TMP"' EXIT

echo "Exporting Ubuntu-24.04 to $TMP/ubuntu.tar..."
wsl --export Ubuntu-24.04 "$TMP/ubuntu.tar"

echo "Importing as $DISTRO to $HOME/.local/share/$DISTRO..."
mkdir -p "$HOME/.local/share/$DISTRO"
wsl --import "$DISTRO" "$HOME/.local/share/$DISTRO" "$TMP/ubuntu.tar" --version 2

echo "Setting default user to 'w'..."
wsl -d "$DISTRO" useradd -m -s /bin/bash w
echo "w:123456" | wsl -d "$DISTRO" chpasswd

# Configure WSL
wsl -d "$DISTRO" bash -c 'cat > /etc/wsl.conf' <<'CONF'
[automount]
enabled = false

[interop]
enabled = false
appendWindowsPath = false
CONF

echo "Setting up podman and tools..."
wsl -d "$DISTRO" apt-get update
wsl -d "$DISTRO" apt-get install -y podman iptables uidmap

# Install REA
wsl -d "$DISTRO" npm install -g --prefix /home/w/.local rea-agents@latest

echo "Restart WSL to apply: wsl --shutdown $DISTRO"
echo "Done: $DISTRO created. Login with: wsl -d $DISTRO -u w"
