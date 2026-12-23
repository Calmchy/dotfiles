# My NixOS dotfiles

Configs for:

- driftwm
- umbriel
- fastfetch
- rmpc
- Noctalia v5

## Layout

```
dotfiles/
├── .config/       # active configs, linked into ~/.config
├── .config-old/   # old configs kept for reference, not linked
├── install.sh
├── sync.sh
└── README.md
```

Press Ctrl+H in Thunar to show hidden folders.

## Requirements

The apps are **not** installed by this repo. Install them through your NixOS configuration first, along with `git`.

## Install

```bash
git clone https://github.com/Calmchy/dotfiles.git ~/dotfiles
cd ~/dotfiles
bash install.sh
```

`install.sh` links each app folder in `.config/` into `~/.config`. Run it again if you move the repo. An existing folder is renamed to `<name>.backup.<number>` if the repo already has a copy. Folders managed by Home Manager are skipped.

## Load the Noctalia config

Changes made in the Settings window override `config.toml`, so move them aside:

```bash
if [ -f ~/.local/state/noctalia/settings.toml ]; then
  mv ~/.local/state/noctalia/settings.toml ~/noctalia-settings.backup.toml
fi

noctalia config validate
noctalia msg config-reload
```

Plugins need an internet connection. If one is missing:

```bash
noctalia msg plugins list
noctalia msg plugins enable <author>/<plugin>
```

Wallpapers and the hotspot connection may need to be set up again.

## Save changes

```bash
bash ~/dotfiles/sync.sh
```

This exports the current Noctalia settings, commits everything, pulls and pushes.

## Get changes from GitHub

```bash
cd ~/dotfiles
git pull --rebase
```

Commit or sync local changes first.