#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
# shellcheck source=../lib/common.sh
source "${SCRIPT_DIR}/../lib/common.sh"
require_root
check_platform

install_packages \
  build-essential clang cmake gdb git-lfs lldb make ninja-build pkg-config \
  python3 python3-dev python3-pip python3-venv shellcheck shfmt strace \
  valgrind
