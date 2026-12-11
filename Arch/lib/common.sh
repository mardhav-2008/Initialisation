#!/usr/bin/env bash
set -Eeuo pipefail
PACMAN_UPDATED="${PACMAN_UPDATED:-0}"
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
  if [[ "${PACMAN_UPDATED}" -eq 0 ]]; then
    pacman -Syu --needed --noconfirm "$@"
    PACMAN_UPDATED=1
  else
    pacman -S --needed --noconfirm "$@"
  fi
}
