#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

# Debian 13 splits the CLI into docker-cli; Debian 12's docker.io package
# provides the CLI itself.
if [[ "${VERSION_ID}" == "13" ]]; then
  install_packages docker.io docker-cli docker-compose
else
  install_packages docker.io docker-compose
fi

cat <<'EOF'

Docker packages are installed.
Check service state with: systemctl status docker
If you want to run Docker without sudo, review the security implications
before adding your account to the docker group (membership is effectively
root-equivalent).
EOF
