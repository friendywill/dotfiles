# Personal Dotfiles

This repo contains all of the personal dotfiles for my
personal configuration.

## Installation

### Base

1. Run:

For Linux:

```bash
/bin/sh -c "$(curl -fsSL https://raw.githubusercontent.com/friendywill/dotfiles/refs/heads/master/scripts/setup.sh)"
```

or for Windows:
> NOTE: This is yet to be completed, some unlisted manual steps are required.
>
> Enable Developer Mode first (Settings > System > For developers) so chezmoi
> can create the Neovim symlink (`%LOCALAPPDATA%\nvim` -> `~/.config/nvim`)
> without admin rights.

```ps1
iex "&{$(irm 'https://get.chezmoi.io/ps1')} -b '$HOME/.local/bin' -- `
init --apply friendywill"
```

1. Ensure git, gcc and curl are installed.

2. Install docker (The daemon cannot be installed through the Nix package
manager...).
[Install Docker Engine | Docker Docs](https://docs.docker.com/engine/install/)

3. Run Git setup, only for github,

4. Set default browser if applicable,

5. Go into tmux, prefix + I,

6. Ensure a nerd font is used with whatever terminal you use
[Nerd Fonts - Iconic font aggregator, glyphs/icons collection, & fonts patcher](https://www.nerdfonts.com/),

7. Done!
