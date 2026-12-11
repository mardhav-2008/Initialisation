#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

# Uses Debian's packaged engine and Compose v1 package. This avoids adding
# third-party APT repositories or importing external signing keys.
install_packages docker.io docker-compose

cat <<'EOF'

Docker packages are installed.
Check service state with: systemctl status docker
If you want to run Docker without sudo, review the security implications
before adding your account to the docker group (membership is effectively
root-equivalent).
EOF
