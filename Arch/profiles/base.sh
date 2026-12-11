#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
install_packages bash-completion btop ca-certificates curl bind-tools file git gnupg htop jq less lsof man-db man-pages nano neovim net-tools openssh pciutils p7zip rsync sudo tmux tree unzip usbutils vim wget zip xz
