#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
install_packages docker.io docker-compose-v2
cat <<'EOF'
Docker packages installed. Review service and group policy before enabling
the daemon or granting users access; docker group membership is root-equivalent.
EOF
