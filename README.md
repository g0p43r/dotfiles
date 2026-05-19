# Dotfiles

Personal terminal configuration for a macOS development environment. The setup is centered around Zsh, Ghostty, Oh My Posh, Fastfetch, and a small set of modern CLI tools.

## What is in this repository

```text
.
├── fastfetch/       Fastfetch profile used as the interactive shell welcome screen
├── ghostty/         Ghostty terminal configuration and shader files
├── ohmyposh/        Oh My Posh prompt theme
└── zsh/             Zsh configuration and Zsh plugin submodules
```

## Purpose

These dotfiles are used to keep the terminal environment reproducible across machines:

- `ghostty/config` configures Ghostty with the `Synthwave` theme, Zsh as the default command, and `Hack Nerd Font Mono` for proper prompt and icon rendering.
- `ohmyposh/matrix.omp.json` defines a multi-line prompt with OS, path, Git status, language runtime versions, command duration, exit status, battery, and time segments.
- `fastfetch/config.jsonc` defines a compact system summary shown when a new top-level interactive shell starts.
- `zsh/.zshrc` configures editor defaults, history, PATH entries, aliases, completion, FZF integration, Oh My Posh, optional machine-local config, and the Fastfetch welcome message.
- `zsh/zsh-autosuggestions` and `zsh/zsh-syntax-highlighting` are Git submodules for third-party Zsh plugins used by `.zshrc`.

## Requirements

Install the required tools with Homebrew:

```sh
brew install ghostty oh-my-posh fastfetch fzf fd eza bat neovim
```

The terminal config expects this font:

```sh
brew install --cask font-hack-nerd-font
```

Ghostty should use `Hack Nerd Font Mono`. Without a Nerd Font, prompt symbols and file icons may render as missing glyphs.

## Suggested installation

Clone this repository with submodules:

```sh
git clone --recurse-submodules <repo-url> dotfiles
cd dotfiles
```

If the repository was already cloned without submodules, initialize them manually:

```sh
git submodule update --init --recursive
```

Create the target configuration directories:

```sh
mkdir -p ~/.config/ghostty ~/.config/fastfetch ~/.config/ohmyposh
```

Copy or symlink the configs:

```sh
ln -sf "$PWD/ghostty/config" ~/.config/ghostty/config
ln -sf "$PWD/fastfetch/config.jsonc" ~/.config/fastfetch/config.jsonc
ln -sf "$PWD/ohmyposh/matrix.omp.json" ~/.config/ohmyposh/matrix.omp.json
ln -sf "$PWD/zsh/.zshrc" ~/.zshrc
```

Link the Zsh plugin submodules where `.zshrc` expects them:

```sh
mkdir -p ~/.oh-my-zsh/custom/plugins
ln -sfn "$PWD/zsh/zsh-autosuggestions" ~/.oh-my-zsh/custom/plugins/zsh-autosuggestions
ln -sfn "$PWD/zsh/zsh-syntax-highlighting" ~/.oh-my-zsh/custom/plugins/zsh-syntax-highlighting
```

Restart the shell after installation:

```sh
exec zsh
```

## Notes

- `~/.zshrc.local` is sourced at the end of `.zshrc` for machine-specific settings that should not be committed.
- The shell uses `nvim` as both `EDITOR` and `VISUAL`.
- `fzf` uses `fd`, `bat`, and `eza` for file search, previews, and directory previews.
- `fastfetch` runs only for top-level interactive shells.
- Zsh plugins are tracked as submodules, so update them explicitly with `git submodule update --remote` when needed.
