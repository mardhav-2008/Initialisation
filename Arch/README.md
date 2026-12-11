# Arch Linux initialization

Modular setup profiles for Arch Linux.

## Usage

```bash
git clone https://github.com/mardhav-2008/Initialisation.git
cd Initialisation
sudo bash Arch/install.sh --help
sudo bash Arch/install.sh base desktop development
```

Profiles: `base`, `desktop`, `server`, `development`, `docker`, `security`.

The installer uses pacman and targets Arch Linux. It does not install an AUR helper, configure a desktop environment, enable services, change firewall rules, or reboot automatically. Review scripts before running them.
