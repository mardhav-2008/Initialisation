#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  chrony ethtool fail2ban logrotate ncdu nmap openssh-server smartmontools \
  sysstat tcpdump python3-systemd

# Use journald directly so the SSH jail works without requiring rsyslog.
install -d -m 0755 /etc/fail2ban/jail.d
cat > /etc/fail2ban/jail.d/sshd-systemd.local <<'EOF'
[sshd]
enabled = true
backend = systemd
EOF

systemctl enable fail2ban.service
systemctl restart fail2ban.service
