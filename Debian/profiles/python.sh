#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  python3 python3-dev python3-full python3-venv python3-pip pipx \
  python3-numpy python3-scipy python3-pandas python3-matplotlib \
  python3-sympy python3-seaborn python3-sklearn python3-opencv \
  python3-pytest python3-yaml python3-serial python3-dateutil

if [[ -n "${SUDO_USER:-}" && "${SUDO_USER}" != "root" ]] && id "${SUDO_USER}" >/dev/null 2>&1; then
  if sudo -u "${SUDO_USER}" -H pipx list --short 2>/dev/null | grep -qE '^uv([[:space:]]|$)'; then
    sudo -u "${SUDO_USER}" -H pipx upgrade uv
  else
    sudo -u "${SUDO_USER}" -H pipx install uv
  fi
  sudo -u "${SUDO_USER}" -H pipx ensurepath
  log "Astral uv installed for ${SUDO_USER} through pipx."
else
  cat <<'EOF'
pipx is installed. Install uv in your normal user account (not with sudo):
  pipx install uv
  pipx ensurepath
EOF
fi
