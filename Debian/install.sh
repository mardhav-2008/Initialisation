#!/usr/bin/env bash
set -Eeuo pipefail

SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=lib/common.sh
source "${SCRIPT_DIR}/lib/common.sh"

usage() {
  cat <<'EOF'
Debian initialization

Prerequisite:
  Install Git yourself before cloning this repository:
    sudo apt update
    sudo apt install -y git

Then clone the repository and run:
  git clone https://github.com/mardhav-2008/Initialisation.git
  cd Initialisation
  sudo bash Debian/install.sh workstation

Usage:
  sudo bash Debian/install.sh <profile> [profile ...]

Profiles:
  base          Common system baseline and CLI utilities
  desktop       Desktop applications and workstation tools
  development   C/C++ compilers, build systems, debuggers and analysis tools
  python        Python development stack, scientific packages and uv
  robotics      Robotics, simulation and ROS workspace tooling
  embedded      ESP-IDF, serial, flashing and embedded-development prerequisites
  docker        Debian-packaged Docker Engine and Compose
  ros2-lyrical   ROS 2 Lyrical source build on Debian 13 (large/long build)
  workstation   base + desktop + development + python + robotics + embedded + docker
  server        Server administration and monitoring tools
  security      Firewall and host-security utilities

Examples:
  sudo bash Debian/install.sh workstation
  sudo bash Debian/install.sh workstation ros2-lyrical
  sudo bash Debian/install.sh base server docker security

ROS 2 Lyrical on Debian 13 is Tier 3 and must be built from source.
The ROS profile downloads a large source workspace and asks before building.

Supported systems: Debian 12 (Bookworm), Debian 13 (Trixie).
Review scripts before running them. No reboot or firewall rules are changed.
EOF
}

if [[ "${1:-}" == "-h" || "${1:-}" == "--help" ]]; then
  usage
  exit 0
fi

(($# > 0)) || { usage; exit 2; }

# Git is deliberately a manual bootstrap prerequisite: users install it,
# clone this repository, and then run the initialization profiles.
command -v git >/dev/null 2>&1 || die "Git is required to obtain this repository. Install it first with: sudo apt update && sudo apt install -y git"

require_root
check_platform

# Expand the convenience profile without changing the independent profiles.
profiles=()
for requested in "$@"; do
  if [[ "$requested" == "workstation" ]]; then
    profiles+=(base desktop development python robotics embedded docker)
  else
    profiles+=("$requested")
  fi
done

declare -A seen=()
for profile in "${profiles[@]}"; do
  [[ -n "${seen[$profile]:-}" ]] && continue
  seen[$profile]=1
  case "$profile" in
    base|desktop|development|python|robotics|embedded|docker|ros2-lyrical|server|security) ;;
    *) die "Unknown profile: $profile (use --help to list profiles)." ;;
  esac
done

# Export the flag so each profile's separate Bash process reuses this update.
log "Refreshing APT package indexes once"
apt-get update
export APT_UPDATED=1

for profile in "${profiles[@]}"; do
  [[ "${seen[$profile]:-}" == "done" ]] && continue
  seen[$profile]=done
  log "Running profile: $profile"
  bash "${SCRIPT_DIR}/profiles/${profile}.sh"
done

log "Selected Debian initialization profiles completed."
