#!/usr/bin/env bash
set -Eeuo pipefail

DEBIAN_ROOT="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
APT_UPDATED="${APT_UPDATED:-0}"

log() { printf '\n[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

require_root() {
  if [[ "${EUID}" -ne 0 ]]; then
    die "Run this installer with sudo or as root."
  fi
}

check_platform() {
  [[ -r /etc/os-release ]] || die "Cannot identify the operating system."
  # shellcheck disable=SC1091
  source /etc/os-release
  [[ "${ID:-}" == "debian" ]] || die "Only Debian is supported (detected: ${ID:-unknown})."
  case "${VERSION_ID:-}" in
    12|13) ;;
    *) die "Supported releases are Debian 12 (Bookworm) and Debian 13 (Trixie); detected ${VERSION_ID:-unknown}." ;;
  esac
}

apt_update() {
  if [[ "${APT_UPDATED}" -eq 0 ]]; then
    log "Refreshing APT package indexes"
    apt-get update
    APT_UPDATED=1
  fi
}

install_packages() {
  (($# > 0)) || return 0
  apt_update
  log "Installing: $*"
  DEBIAN_FRONTEND=noninteractive apt-get install -y --no-install-recommends "$@"
}
