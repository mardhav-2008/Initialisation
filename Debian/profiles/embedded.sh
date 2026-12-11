#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  git wget curl flex bison gperf cmake ninja-build ccache \
  libffi-dev libssl-dev dfu-util libusb-1.0-0-dev libudev-dev \
  openocd avrdude picocom minicom screen tio \
  usbutils pciutils udev python3-serial python3-venv

if [[ -n "${SUDO_USER:-}" && "${SUDO_USER}" != "root" ]] && id "${SUDO_USER}" >/dev/null 2>&1; then
  usermod -aG dialout "${SUDO_USER}"
  log "Added ${SUDO_USER} to dialout for serial-device access (log out and back in)."
fi

cat <<'EOF'

Embedded-development prerequisites are installed.
ESP-IDF itself is not cloned or configured automatically. Follow Espressif's
official ESP-IDF installation guide as your normal user so toolchains and
export scripts live in that user's home directory.
EOF
