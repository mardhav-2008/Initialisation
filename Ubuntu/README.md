# Ubuntu initialization

Modular setup profiles for Ubuntu Desktop and Server.

## Usage

```bash
git clone https://github.com/mardhav-2008/Initialisation.git
cd Initialisation
sudo bash Ubuntu/install.sh --help
sudo bash Ubuntu/install.sh base desktop development
```

Profiles: `base`, `desktop`, `server`, `development`, `docker`, `security`.

Targets supported Ubuntu LTS releases (22.04, 24.04, and 26.04 where available). Uses Ubuntu APT repositories. It does not configure a desktop environment, enable services, change firewall rules, or reboot automatically. Review scripts before running them.
