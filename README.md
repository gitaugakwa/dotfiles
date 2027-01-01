# dotfiles

Personal dotfiles, managed with [chezmoi](https://www.chezmoi.io/).

## What's here

- Shells: bash, fish, starship prompt
- Terminals: Ghostty (Flatpak), Alacritty theme
- Desktop: niri, DMS, GTK 3/4, Qt6ct, xsettingsd, KDE Plasma settings
- Tools: vim, htop, opencode, herdr, dsearch
- Packages: `Brewfile` listing Homebrew formulae, casks and Flatpak apps
- Windows packages: `scoopfile.json`, a Scoop export (restore with `scoop import scoopfile.json`, refresh with `scoop export > scoopfile.json`)

## Install on a new machine

```sh
chezmoi init --apply gitaugakwa
```

## Day to day

```sh
chezmoi add ~/.config/some/file   # start tracking a file
chezmoi re-add                    # pick up edits made to tracked files
chezmoi diff                      # preview what apply would change
chezmoi cd                        # jump to this repo
```

## Packages

`chezmoi apply` runs `brew bundle install` against the `Brewfile` whenever it
changes, so Homebrew must be installed first. Existing packages are not upgraded.

After installing or removing something, refresh the list from the repo folder:

```sh
brew bundle dump --force --file=Brewfile
```

Secrets, tokens and machine state are deliberately left out.
