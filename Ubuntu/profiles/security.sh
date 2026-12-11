#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
install_packages apparmor apparmor-utils auditd ufw
cat <<'EOF'
Security tools installed. No firewall rules were changed and no services
were enabled. Configure policy before enabling a firewall on remote hosts.
EOF
