#!/usr/bin/env bash
# =============================================================================
# RunForge VPS Free Starter — Install Docker Engine
# =============================================================================
# Installs Docker CE from the official Docker repository on Ubuntu 22.04/24.04.
#
# Usage:
#   chmod +x docker-install.sh
#   sudo ./docker-install.sh
#
# After install, add your user to the docker group:
#   sudo usermod -aG docker YOUR_USERNAME
#   (log out and back in before running docker without sudo)
# =============================================================================

set -euo pipefail

# --- Helpers ---
log() {
  echo "[RunForge] $*"
}

require_root() {
  if [[ "${EUID:-$(id -u)}" -ne 0 ]]; then
    echo "ERROR: Run this script with sudo or as root."
    exit 1
  fi
}

check_ubuntu() {
  if ! grep -qi ubuntu /etc/os-release 2>/dev/null; then
    log "WARNING: This script is designed for Ubuntu. Proceed with caution."
  fi
}

# --- Pre-flight ---
require_root
check_ubuntu

log "Removing old or conflicting Docker packages (if any)..."
apt remove -y docker docker-engine docker.io containerd runc 2>/dev/null || true

log "Installing prerequisites..."
apt update -qq
apt install -y ca-certificates curl gnupg lsb-release

log "Adding Docker official GPG key and APT repository..."
install -m 0755 -d /etc/apt/keyrings
curl -fsSL https://download.docker.com/linux/ubuntu/gpg | gpg --dearmor -o /etc/apt/keyrings/docker.gpg
chmod a+r /etc/apt/keyrings/docker.gpg

echo \
  "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] https://download.docker.com/linux/ubuntu \
  $(. /etc/os-release && echo "$VERSION_CODENAME") stable" \
  > /etc/apt/sources.list.d/docker.list

log "Installing Docker Engine and Compose plugin..."
apt update -qq
apt install -y docker-ce docker-ce-cli containerd.io docker-buildx-plugin docker-compose-plugin

log "Enabling and starting Docker service..."
systemctl enable docker
systemctl start docker

log "Verifying installation..."
docker --version
docker compose version

log "Running hello-world test..."
docker run --rm hello-world

log "Docker installation complete."
log "Next: sudo usermod -aG docker YOUR_USERNAME && re-login"
