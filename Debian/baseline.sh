#!/usr/bin/env bash
set -Eeuo pipefail

# Backwards-compatible entry point. The modular workstation profile respects
# the desktop environment selected during Debian installation.
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
exec bash "${SCRIPT_DIR}/install.sh" workstation
