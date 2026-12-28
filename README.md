# dotfiles

Personal configuration for Arch Linux + zsh + Neovim + niri (Wayland).

Managed as a **bare git repository** living at `~/.dotfiles`, with the work tree at `$HOME`.

## Restore on a new machine

```sh
git clone --bare git@github.com:thegxi/dotfiles.git "$HOME/.dotfiles"
alias dotfiles='git --git-dir="$HOME/.dotfiles" --work-tree="$HOME"'
dotfiles checkout
dotfiles config status.showUntrackedFiles no
dotfiles submodule update --init --recursive   # pulls the nvim config
```

> If `dotfiles checkout` complains that some files already exist, back up and remove them first.

## What's tracked

- Shell: `.zshrc`, `.p10k.zsh`, `.bashrc`, `.bash_profile`
- Claude Code: `.claude/settings.json.example` (non-secret settings)
- `.config/`: kitty, niri, niri-bar, wpaperd
- Neovim: `.config/nvim` (git submodule → `thegxi/nvim`)

## Secrets

Secrets are deliberately **not** committed. Put the Claude Code API token in
`~/.claude/settings.local.json` (never tracked):

```json
{ "env": { "ANTHROPIC_AUTH_TOKEN": "sk-..." } }
```

Copy `.claude/settings.json.example` → `.claude/settings.json` if needed, then keep the token in `settings.local.json`.
