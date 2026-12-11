#!/usr/bin/env bash
set -Eeuo pipefail
log() { printf '\n[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }
require_root() { [[ "${EUID}" -eq 0 ]] || die "Run with sudo or as root."; }
check_platform() {
  [[ -r /etc/os-release ]] || die "Cannot identify operating system."
  # shellcheck disable=SC1091
  source /etc/os-release
  [[ "${ID:-}" == arch ]] || die "Only Arch Linux is supported."
}
install_packages() {
  (($# > 0)) || return 0
  log "Installing: $*"
  pacman -Syu --needed --noconfirm "$@"
}
