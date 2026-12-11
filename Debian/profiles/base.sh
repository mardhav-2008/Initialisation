#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  apt-transport-https bash-completion btop ca-certificates curl dnsutils \
  file git gnupg htop jq less lsof man-db manpages nano net-tools \
  openssh-client pciutils p7zip-full rsync sudo tmux tree unzip usbutils \
  vim wget zip xz-utils
