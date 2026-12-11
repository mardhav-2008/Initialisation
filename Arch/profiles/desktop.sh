#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
# Application layer only; no desktop environment or graphics drivers are installed.
install_packages ark firefox libreoffice-fresh gwenview noto-fonts noto-fonts-emoji okular mpv vlc
