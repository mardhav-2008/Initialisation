#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

[[ "${VERSION_ID:-}" == "13" ]] || die "ROS 2 Lyrical is configured here only for Debian 13 (Trixie). Debian 12 is not a supported target for this profile."
[[ -n "${SUDO_USER:-}" && "${SUDO_USER}" != "root" ]] || die "Run through sudo from your normal user, not from a root login, so the ROS workspace can be created with the correct ownership."

target_user="${SUDO_USER}"
target_group="$(id -gn "${target_user}")"
target_home="$(getent passwd "${target_user}" | cut -d: -f6)"
[[ -n "${target_home}" && -d "${target_home}" ]] || die "Could not resolve the home directory for ${target_user}."
workspace="${target_home}/ros2_lyrical"
manifest_url="https://raw.githubusercontent.com/ros2/ros2/lyrical/ros2.repos"

cat <<EOF
ROS 2 Lyrical on Debian 13 (Trixie)

Debian 13 is a Tier 3 ROS Lyrical platform. The supported path is a source
build, not Ubuntu binary packages. This profile will:
  1. Install source-build tooling and ROS dependency tools.
  2. Download the official Lyrical source manifest.
  3. Import the ROS source repositories into:
     ${workspace}
  4. Resolve dependencies with rosdep.
  5. Ask before compiling the full source workspace.

The source checkout and build are large and can take a long time. Keep several
GB of free disk space (more is better). Build parallelism is limited to two
workers to reduce memory pressure.
EOF

read -r -p "Continue with ROS 2 Lyrical source setup? [y/N] " answer
[[ "${answer}" =~ ^[Yy]$ ]] || { log "ROS 2 Lyrical setup cancelled."; exit 0; }

install_packages \
  git curl wget build-essential cmake ninja-build pkg-config \
  python3-dev python3-pip python3-venv python3-setuptools python3-wheel \
  colcon python3-colcon-argcomplete python3-colcon-bash \
  python3-colcon-cmake python3-colcon-defaults python3-colcon-devtools \
  python3-colcon-library-path python3-colcon-metadata \
  python3-colcon-notification python3-colcon-output \
  python3-colcon-package-information python3-colcon-package-selection \
  python3-colcon-parallel-executor python3-colcon-python-setup-py \
  python3-colcon-recursive-crawl python3-colcon-ros python3-colcon-test-result \
  python3-rosdep2 vcstool python3-argcomplete python3-empy \
  python3-numpy python3-yaml python3-lark python3-catkin-pkg \
  python3-rosdistro python3-rospkg

if [[ ! -f /etc/ros/rosdep/sources.list.d/20-default.list ]]; then
  rosdep init
fi
sudo -u "${target_user}" -H rosdep update

install -d -o "${target_user}" -g "${target_group}" "${workspace}/src"
if [[ ! -s "${workspace}/ros2.repos" ]]; then
  curl --fail --location --retry 3 "${manifest_url}" -o "${workspace}/ros2.repos"
  chown "${target_user}:${target_group}" "${workspace}/ros2.repos"
fi

if [[ -z "$(find "${workspace}/src" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
  sudo -u "${target_user}" -H vcs import "${workspace}/src" < "${workspace}/ros2.repos"
else
  log "Source directory is not empty; leaving existing repositories untouched."
  log "If this is an existing checkout, update it manually with vcstool."
fi

log "Resolving ROS 2 Lyrical dependencies with rosdep"
rosdep install --from-paths "${workspace}/src" --ignore-src --rosdistro lyrical -y

read -r -p "Compile the complete ROS 2 Lyrical workspace now? This can take a long time. [y/N] " build_answer
[[ "${build_answer}" =~ ^[Yy]$ ]] || {
  cat <<EOF

Dependencies are installed and sources are in ${workspace}.
When ready, build as ${target_user}:
  cd "${workspace}"
  colcon build --symlink-install --parallel-workers 2 --cmake-args -DCMAKE_BUILD_TYPE=Release

After a successful build, source:
  source "${workspace}/install/local_setup.bash"
EOF
  exit 0
}

sudo -u "${target_user}" -H bash -c 'cd "$1" && colcon build --symlink-install --parallel-workers 2 --cmake-args -DCMAKE_BUILD_TYPE=Release' _ "${workspace}"

cat <<EOF

ROS 2 Lyrical source build completed.
Use it in a new shell with:
  source "${workspace}/install/local_setup.bash"

Add that line to your shell startup file only if you want this workspace loaded
automatically in every interactive shell.
EOF
