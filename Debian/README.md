# Debian initialization

Modular initialization scripts for Debian desktop and server systems.

## Quick start

Clone the repository, then run the installer from the repository root:

```bash
git clone https://github.com/mardhav-2008/Initialisation.git
cd Initialisation
bash Debian/install.sh --help
```

Choose a profile:

- `base`: common system baseline and useful CLI utilities.
- `desktop`: desktop applications and workstation utilities.
- `server`: server administration, networking, and service tools.
- `development`: compilers, build systems, Git, Python, and common development utilities.
- `docker`: Debian-packaged Docker Engine and Compose plugin.
- `security`: basic firewall tooling (does not enable or change firewall rules).

Run one or more profiles, for example:

```bash
sudo bash Debian/install.sh base desktop development
sudo bash Debian/install.sh base server docker security
```

The installer is intended for Debian 12 (Bookworm) and Debian 13 (Trixie). It refuses to run on other distributions. Review scripts before running them on a machine you care about.

## Design

- Profiles are independent and can be combined.
- Package installation uses Debian APT repositories.
- Operations are intended to be repeatable.
- No automatic reboot, firewall enablement, SSH exposure, or service configuration changes.
- Optional packages are kept out of the base profile.

## Notes

The scripts install packages, but they do not attempt to configure every application. Desktop environments, display managers, network configuration, SSH policy, and firewall rules are deliberately left under the operator's control.
