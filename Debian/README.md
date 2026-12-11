# Debian initialization

A modular Debian setup for a shared robotics and systems-development workstation.

The default workstation profile installs the everyday desktop utilities and the
C/C++, Python, robotics and embedded development foundations. ROS 2 Lyrical is
kept as a separate opt-in profile because Debian 13 is a Tier 3 platform and
Lyrical must be built from source there.

## Quick start

```bash
sudo apt update
sudo apt install -y git
git clone https://github.com/mardhav-2008/Initialisation.git
cd Initialisation
sudo bash Debian/install.sh --help
```

For a complete general-purpose development workstation:

```bash
sudo bash Debian/install.sh workstation
```

For ROS 2 Lyrical as well:

```bash
sudo bash Debian/install.sh workstation ros2-lyrical
```

The ROS profile checks the Debian release, installs build prerequisites,
creates a user-owned source workspace, imports the official Lyrical source
manifest, resolves dependencies, and asks before starting the lengthy build.
Dependency installation runs as the invoking user so it shares that user's
rosdep cache. Re-running the profile imports missing repositories without
overwriting existing checkouts.

## Profiles

| Profile | Purpose |
|---|---|
| `base` | CLI utilities, Git, networking diagnostics, archive tools |
| `desktop` | Common desktop applications; does not replace your desktop environment |
| `development` | GCC/G++, Clang/LLVM, CMake, Ninja, Meson, GDB, LLDB, sanitizers/debugging utilities |
| `python` | Python, venv, pipx, scientific stack, testing tools and Astral uv |
| `robotics` | ROS workspace utilities, colcon, rosdep, vcstool, math/vision/serial dependencies and serial terminals |
| `embedded` | ESP-IDF prerequisites, Python venv support, OpenOCD, DFU/AVR tools, serial terminals and USB utilities; adds the invoking user to dialout |
| `docker` | Debian-packaged Docker Engine, CLI and Compose |
| `ros2-lyrical` | ROS 2 Lyrical source build for Debian 13 (large download and compilation) |
| `server` | Server administration, monitoring and Fail2ban configured to read the systemd journal |
| `security` | AppArmor, auditd and UFW tools; does not enable the firewall |

Run individual profiles or combine them. `workstation` expands to
`base desktop development python robotics embedded docker`. APT indexes are
refreshed once per installer invocation.

## Python and uv

The Python profile installs Debian's interpreter and system packages for
scientific computing, plus pipx. It installs Astral's `uv` for the invoking
sudo user rather than into root's home. Project dependencies should be managed
inside project environments with uv; avoid using sudo pip.

## ROS 2 Lyrical on Debian

ROS 2 Lyrical lists Debian 13 (Trixie) as Tier 3. Tier 3 platforms require a
source build; the ROS profile therefore does not add Ubuntu repositories or
install Ubuntu binary packages on Debian. It uses the official
`ros2/ros2` `lyrical` source manifest.

The profile installs stable Rust with rustup for the invoking user (the
Debian-packaged compiler may be too old for Zenoh's Cargo dependencies), then
loads that user's Cargo environment for the build. It also normalizes ownership
of an existing workspace before user-level operations and retries transient
`rosdep update` network failures. Dependency resolution skips the known
source-build keys `fastcdr`, `rti-connext-dds-7.7.0`, `urdfdom_headers`
and the Debian vcstool mapping `python3-vcstool`. The source build is
substantial. Allow several GB of free space and plenty of time. The script
asks for confirmation before compiling.
For a production or team-wide ROS environment, use the same Debian release
and keep the workspace manifest/revisions consistent across machines.

## Desktop behaviour and safety

- The scripts do not install or replace GNOME, KDE, XFCE, a display manager or
  graphics drivers. Select the desktop environment in the Debian installer.
- NetworkManager is not forcibly enabled and existing network configuration
  is not rewritten.
- UFW is installed but not enabled and no firewall rules are changed.
- Docker group membership is not changed automatically; membership is
  effectively root-equivalent.
- The embedded profile adds the invoking user to `dialout`; log out and back
  in for the group change to take effect.
- No automatic reboot, disk partitioning, filesystem formatting or bootloader
  changes are performed.
- Firmware packages are not silently enabled by rewriting APT sources.

## Supported releases

The general Debian profiles support Debian 12 (Bookworm) and Debian 13
(Trixie). ROS 2 Lyrical is restricted to Debian 13 (Trixie).

Review the scripts before running them on a machine you care about. These
scripts have not yet been tested on your installed Debian system.
