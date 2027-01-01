# dotfiles

Personal dotfiles, managed with [chezmoi](https://www.chezmoi.io/).

## What's here

- Shells: bash, fish, starship prompt
- Terminals: Ghostty (Flatpak), Alacritty theme
- Desktop: niri, DMS, GTK 3/4, Qt6ct, xsettingsd, KDE Plasma settings
- Tools: vim, htop, opencode, herdr, dsearch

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

Secrets, tokens and machine state are deliberately left out.
