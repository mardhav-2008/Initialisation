#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages apparmor apparmor-utils auditd ufw

cat <<'EOF'

Security utilities are installed. No firewall rules were changed and UFW
was not enabled. Configure SSH access and firewall policy for this machine
before enabling a firewall, especially on remote systems.
EOF
