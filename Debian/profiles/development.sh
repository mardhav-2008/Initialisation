#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

# Native systems programming and build/debug toolchain.
install_packages \
  build-essential gcc g++ clang clangd clang-format clang-tidy clang-tools \
  cmake cmake-curses-gui ninja-build make meson ccache pkg-config \
  gdb lldb valgrind strace ltrace bear cppcheck \
  git git-lfs git-delta \
  autoconf automake libtool gettext \
  doxygen graphviz manpages-dev libc6-dev linux-libc-dev
