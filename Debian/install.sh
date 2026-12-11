#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

usage() {
  cat <<'EOF'
Debian initialization

Usage:
  sudo bash Debian/install.sh <profile> [profile ...]

Profiles:
  base          Common system baseline and CLI utilities
  desktop       Desktop applications and workstation tools
  server        Server administration and monitoring tools
  development   Compilers, build tools, and language toolchains
  docker        Debian-packaged Docker Engine and Compose
  security      Firewall and host-security utilities

Examples:
  sudo bash Debian/install.sh base desktop development
  sudo bash Debian/install.sh base server docker security

Options:
  -h, --help    Show this help

Supported systems: Debian 12 (Bookworm), Debian 13 (Trixie).
Review the profile scripts before running them. No reboot or firewall
rule changes are performed automatically.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

(($# > 0)) || { usage; exit 2; }

require_root
check_platform

declare -A seen=()
for profile in "$@"; do
  [[ -n "${seen[$profile]:-}" ]] && continue
  seen[$profile]=1
  case "$profile" in
    base|desktop|server|development|docker|security) ;;
    *) die "Unknown profile: $profile (use --help to list profiles)." ;;
  esac
done

for profile in "$@"; do
  [[ "${seen[$profile]:-}" == "done" ]] && continue
  seen[$profile]=done
  log "Running profile: $profile"
  bash "${SCRIPT_DIR}/profiles/${profile}.sh"
done

log "Selected Debian initialization profiles completed."
