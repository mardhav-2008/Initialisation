#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

# Debian Trixie ships colcon as a meta-build tool plus separate extensions.
install_packages \
  colcon python3-colcon-argcomplete python3-colcon-bash \
  python3-colcon-cmake python3-colcon-defaults python3-colcon-devtools \
  python3-colcon-library-path python3-colcon-metadata \
  python3-colcon-notification python3-colcon-output \
  python3-colcon-package-information python3-colcon-package-selection \
  python3-colcon-parallel-executor python3-colcon-python-setup-py \
  python3-colcon-recursive-crawl python3-colcon-ros python3-colcon-test-result \
  python3-rosdep2 vcstool python3-catkin-pkg python3-rosdistro python3-rospkg \
  python3-empy python3-lark python3-argcomplete python3-serial \
  picocom minicom tio \
  python3-pytest-cov python3-pytest-mock \
  libeigen3-dev libasio-dev libtinyxml2-dev libconsole-bridge-dev \
  libboost-all-dev libpoco-dev libyaml-cpp-dev libopencv-dev \
  libpcl-dev liburdfdom-dev liborocos-kdl-dev libassimp-dev \
  libbullet-dev libfreetype-dev libgl1-mesa-dev \
  qtbase5-dev libqt5svg5-dev libqt5opengl5-dev \
  python3-pyqt5 python3-pyqt5.qtsvg

cat <<'EOF'

Robotics build tooling is installed:
  - colcon and its common Debian extensions, rosdep and vcstool
  - Eigen, Boost, OpenCV, PCL, URDF, KDL, Qt and serial-device tooling

This profile does not install a ROS distribution or Gazebo. Use the
ros2-lyrical profile for the ROS 2 Lyrical source build on Debian 13.
EOF
