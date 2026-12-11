#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  python3-colcon-common-extensions python3-rosdep2 python3-vcstool \
  python3-catkin-pkg python3-rosdistro python3-rospkg \
  python3-empy python3-lark python3-argcomplete \
  python3-pytest-cov python3-pytest-mock \
  libeigen3-dev libasio-dev libtinyxml2-dev libconsole-bridge-dev \
  libboost-all-dev libpoco-dev libyaml-cpp-dev libopencv-dev \
  libpcl-dev liburdfdom-dev liborocos-kdl-dev libassimp-dev \
  libbullet-dev libfreetype-dev libgl1-mesa-dev \
  qtbase5-dev libqt5svg5-dev libqt5opengl5-dev \
  python3-pyqt5 python3-pyqt5.qtsvg

cat <<'EOF'

Robotics build tooling is installed:
  - colcon, rosdep and vcstool
  - Eigen, Boost, OpenCV, PCL, URDF, KDL and Qt development libraries

This profile does not install a ROS distribution or Gazebo. Use the
ros2-lyrical profile for the ROS 2 Lyrical source build on Debian 13.
EOF
