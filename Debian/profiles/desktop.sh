#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

# Application/tooling layer only: this does not install or replace a desktop
# environment, display manager, audio stack, or graphics driver.
install_packages \
  ark firefox-esr fonts-liberation fonts-noto-core fonts-noto-color-emoji \
  gwenview libreoffice-calc libreoffice-writer mpv okular vlc
