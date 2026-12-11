#!/usr/bin/env bash
set -Eeuo pipefail
APT_UPDATED="${APT_UPDATED:-0}"
log() { printf '\n[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
require_root() { [[ "${EUID}" -eq 0 ]] || die "Run with sudo or as root."; }
check_platform() {
  [[ -r /etc/os-release ]] || die "Cannot identify operating system."
  # shellcheck disable=SC1091
  source /etc/os-release
  [[ "${ID:-}" == ubuntu ]] || die "Only Ubuntu is supported."
  case "${VERSION_ID:-}" in 22.04|24.04|26.04) ;; *) die "Supported Ubuntu releases: 22.04, 24.04, 26.04."; ; esac
}
apt_update() {
  if [[ "${APT_UPDATED}" -eq 0 ]]; then apt-get update; APT_UPDATED=1; fi
}
install_packages() {
  (($# > 0)) || return 0
  apt_update
  log "Installing: $*"
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$@"
}
