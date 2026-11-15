# CLAUDE.md

Personal dotfiles managed with [chezmoi](https://www.chezmoi.io/). This
directory is the chezmoi **source state** (`~/.local/share/chezmoi`); the
remote is `friendywill/dotfiles`. Targets are Windows and Linux (Linux via
Homebrew + zsh).

## Core rules

- Edit files **here**, in the source state. Never edit the deployed copy in
  `~` — it gets overwritten on the next `chezmoi apply`.
- Do not run `chezmoi apply` (or anything else that writes to `~`) without
  asking. Preview with `chezmoi diff` or `chezmoi apply -n -v` instead.
- One source of truth per tool. Do not add a second copy of a config for
  another OS; handle OS differences with templates or `.chezmoiignore` (see
  below).
- No secrets, tokens, or machine-specific absolute paths in committed files.

## Commands

```sh
chezmoi diff                     # what apply would change in ~
chezmoi apply -n -v              # dry run
chezmoi managed                  # target paths chezmoi manages on this OS
chezmoi ignored                  # target paths ignored on this OS
chezmoi cat ~/.zshrc             # rendered result of a source file
chezmoi execute-template < file  # test a template
chezmoi add ~/.config/foo/bar    # import an existing file into the source state
chezmoi data                     # template variables (.chezmoi.os,
                                 # .chezmoi.homeDir, ...)
```

Linux smoke test: `docker compose -f testing/docker-compose.yaml run ubuntu`
(repo mounted at `/root/dotfiles`).

## Layout

| Source path | Target | Notes |
| --- | --- | --- |
| `dot_zshrc`, `dot_p10k.zsh`, `dot_zsh/` | `~/.zshrc`, ... | zsh + powerlevel10k |
| `dot_wezterm.lua` | `~/.wezterm.lua` | |
| `dot_config/{gh,lazygit,tmux,tuios}/` | `~/.config/...` | |
| `dot_config/nvim/` | `~/.config/nvim` | Neovim (LazyVim) — single copy for both OSes |
| `AppData/Local/symlink_nvim.tmpl` | `%LOCALAPPDATA%\nvim` | Windows only: symlink to `~/.config/nvim` (needs Developer Mode) |
| `AppData/Local/Packages/Microsoft.WindowsTerminal_*/` | Windows Terminal settings | |
| `AppData/Roaming/jesseduffield/lazygit/` | lazygit on Windows | |
| `scripts/`, `testing/`, `Brewfile`, `README.md` | not deployed | listed in `.chezmoiignore` |

`scripts/setup.sh` is the Linux bootstrap (chezmoi init, Homebrew,
`brew bundle`, zsh). CLI tools for Linux go in `Brewfile`.

## Creating and naming files

Use chezmoi source-state naming; the filename encodes the target's attributes.

- `dot_foo` → `.foo`. Applies to every path segment (`dot_config/foo/dot_bar`).
- `private_` (0600/0700), `executable_`, `readonly_`, `symlink_`, `exact_`
  (remove unmanaged children of a directory). Prefix order matters: e.g.
  `private_executable_dot_foo`.
- `*.tmpl` — rendered as a Go template. Add the suffix only when the file
  needs it.
- `run_once_`, `run_onchange_` (+ `before_`/`after_`) — scripts executed on
  apply; they are not copied to `~`. Make them idempotent. Use `.sh.tmpl` /
  `.ps1.tmpl` with an OS guard so a script only runs where it makes sense.
- Repo-only files (docs, helper scripts, CI) must be added to `.chezmoiignore`,
  otherwise they are deployed into `~`.
- Prefer `chezmoi add <target>` over hand-creating source files so attributes
  are encoded correctly.

## Cross-platform (Windows + Linux)

Pick the lightest mechanism that works:

1. **Same content, same path on both** — plain file, nothing special.
2. **File only relevant to one OS** — keep the plain file and gate it in
   `.chezmoiignore`. `.chezmoiignore` is always a template and its patterns
   match **target** paths (`.config/nvim`, not `dot_config/nvim`).
3. **Same content, different path per OS** — keep one real copy and point the
   other OS at it (e.g. a `symlink_*.tmpl`, or an env var such as
   `XDG_CONFIG_HOME` that makes the tool read the shared location). Do not
   duplicate the directory.
4. **Small content differences** — make the file a `.tmpl` and branch on
   `.chezmoi.os` (`"windows"`, `"linux"`, `"darwin"`):

   ```
   {{ if eq .chezmoi.os "windows" -}}
   ...
   {{- else -}}
   ...
   {{- end }}
   ```

   For configs with their own runtime language (Lua for nvim/wezterm, zsh),
   prefer a runtime check inside the file (`vim.fn.has("win32")`,
   `wezterm.target_triple`, `$OSTYPE`) over a chezmoi template — the file stays
   valid and lintable.

Never hardcode home directories: use `{{ .chezmoi.homeDir }}` in templates,
`~`/`$HOME` in shell, `vim.fn.stdpath(...)` / `vim.env.HOME` in Lua. Use
forward slashes in templates.

Machine-specific values belong in chezmoi config data (`[data]` in the local
`chezmoi.toml`, ideally generated from a `.chezmoi.toml.tmpl` in this repo),
not in the configs themselves.

## Commits

Conventional Commits with a tool scope, as in the existing history:
`feat(neovim): add taplo`, `fix(zsh): add pixi activate hook`, `chore(wt):
update appearance`. Scopes in use: `neovim`, `lazy`, `zsh`, `wezterm`, `wt`,
`tuios`. One tool per commit.

## Record all prompts

All prompts to Claude, and responses by Claude, should be recorded in a
CLAUDE-HISTORY.md file.

