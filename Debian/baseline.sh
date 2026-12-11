#!/usr/bin/env bash
set -Eeuo pipefail

# Minimal usable Debian workstation baseline.
# Supports Debian 12 (Bookworm) and Debian 13 (Trixie).

log() { printf '\n[%s] %s\n' "$(date '+%H:%M:%S')" "$*"; }
die() { printf 'Error: %s\n' "$*" >&2; exit 1; }

[[ "$EUID" -eq 0 ]] || die "Run with: sudo bash Debian/baseline.sh"
[[ -r /etc/os-release ]] || die "Cannot identify this operating system."
# shellcheck disable=SC1091
source /etc/os-release
[[ "$ID" == debian ]] || die "This script supports Debian only."
case "$VERSION_ID" in
  12|13) ;;
  *) die "Supported versions: Debian 12 and 13 (detected ${VERSION_ID:-unknown})." ;;
esac

if [[ -n "${SSH_CONNECTION:-}" ]]; then
  die "Run this locally, not over SSH: enabling NetworkManager can affect connectivity."
fi

export DEBIAN_FRONTEND=noninteractive

log "Refreshing APT package indexes"
apt-get update

# Prefer LightDM on a fresh/minimal install. If another display manager is
# already installed, do not forcibly replace its selection.
if ! dpkg-query -W -f='${Status}' gdm3 sddm 2>/dev/null | grep -q "install ok installed"; then
  printf '%s\n' "lightdm shared/default-x-display-manager select lightdm" | debconf-set-selections
fi

log "Installing the basic desktop, networking, audio and utility stack"
apt-get install -y --no-install-recommends \
  sudo ca-certificates curl wget git gnupg \
  bash-completion btop htop jq less lsof man-db manpages \
  nano vim tmux tree rsync unzip zip p7zip-full \
  pciutils usbutils lshw ethtool dnsutils iproute2 \
  network-manager network-manager-gnome \
  xserver-xorg xfce4 xfce4-goodies lightdm lightdm-gtk-greeter \
  gvfs gvfs-backends udisks2 \
  pipewire-audio wireplumber pipewire-pulse pavucontrol \
  bluez blueman \
  fonts-dejavu-core fonts-noto-core fonts-noto-color-emoji

# Firmware packages are in Debian's non-free-firmware component. Install
# whichever packages are available in the machine's currently enabled repos.
firmware_packages=()
for package in firmware-linux firmware-linux-nonfree firmware-misc-nonfree \
               firmware-iwlwifi firmware-realtek firmware-amd-graphics; do
  candidate="$(apt-cache policy "$package" 2>/dev/null | awk '/Candidate:/ {print $2; exit}')"
  if [[ -n "$candidate" && "$candidate" != "(none)" ]]; then
    firmware_packages+=("$package")
  fi
done

if (("${#firmware_packages[@]}" > 0)); then
  log "Installing available firmware packages: ${firmware_packages[*]}"
  apt-get install -y --no-install-recommends "${firmware_packages[@]}"
  if command -v update-initramfs >/dev/null 2>&1; then
    update-initramfs -u
  fi
else
  cat >&2 <<'EOF'
WARNING: No non-free firmware packages are available from the configured APT
repositories. If Wi-Fi or graphics hardware needs proprietary firmware,
enable the 'non-free-firmware' repository component, run apt-get update,
and rerun this script.
EOF
fi

# Give the invoking sudo user normal sudo access if they are not already in it.
if [[ -n "${SUDO_USER:-}" && "${SUDO_USER}" != root ]] && id "$SUDO_USER" >/dev/null 2>&1; then
  usermod -aG sudo "$SUDO_USER"
  log "Ensured ${SUDO_USER} is in the sudo group (takes effect after logging in again)."
fi

log "Enabling baseline services"
systemctl enable NetworkManager.service
systemctl enable bluetooth.service
systemctl enable lightdm.service
systemctl set-default graphical.target

log "Baseline installation complete."
cat <<'EOF'

Next steps:
  1. Reboot: sudo reboot
  2. Log in to the XFCE desktop.
  3. Check Wi-Fi from the NetworkManager tray applet.

Notes:
  - Firmware packages are installed only when available in configured APT repos.
  - NVIDIA's proprietary driver is deliberately not installed automatically.
  - Existing display-manager selections are not forcibly replaced.
  - This script does not repartition disks or alter /etc/network/interfaces.
EOF
