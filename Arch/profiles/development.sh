#!/usr/bin/env bash
set -Eeuo pipefail
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd)"
source "${SCRIPT_DIR}/../lib/common.sh"
require_root; check_platform
install_packages base-devel clang cmake gdb git-lfs lldb make ninja pkgconf python python-pip shellcheck shfmt strace valgrind
