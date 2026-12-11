#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/lib/common.sh"

usage() {
  cat <<'EOF'
Ubuntu initialization
Usage: sudo bash Ubuntu/install.sh <profile> [profile ...]
Profiles: base desktop server development docker security
Options: -h, --help
EOF
}
if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then usage; exit 0; fi
(($# > 0)) || { usage; exit 2; }
require_root
check_platform

declare -A seen=()
for profile in "$@"; do
  case "$profile" in base|desktop|server|development|docker|security) ;; *) die "Unknown profile: $profile";; esac
  [[ -n "${seen[$profile]:-}" ]] && continue
  seen[$profile]=1
done

# Refresh indexes once; child profile processes inherit this state.
log "Refreshing APT package indexes once"
apt-get update
export APT_UPDATED=1

for profile in "$@"; do
  [[ "${seen[$profile]}" == done ]] && continue
  seen[$profile]=done
  log "Running profile: $profile"
  bash "${SCRIPT_DIR}/profiles/${profile}.sh"
done
log "Selected Ubuntu profiles completed."
