#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
# Application layer only; does not install/replace GNOME, display managers, or drivers.
install_packages firefox libreoffice-calc libreoffice-writer fonts-noto-core fonts-noto-color-emoji okular ark gwenview mpv vlc
