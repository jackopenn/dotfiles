# Dotfiles

Personal dotfiles managed with [GNU Stow](https://www.gnu.org/software/stow/).

## Things to Install on a New Machine

Install the Xcode command-line tools and [Homebrew](https://brew.sh/) first:

```bash
xcode-select --install
```

Then install the command-line tools and applications used by these dotfiles:

```bash
brew install stow neovim git-lfs
brew install --cask aerospace ghostty git-credential-manager
```

Also install:

- Rex (terminal and multiplexer)
- [Oh My Zsh](https://ohmyz.sh/) at `~/.oh-my-zsh`
- [nvm](https://github.com/nvm-sh/nvm) at `~/.nvm`

## Setup

```bash
# Clone to home directory
git clone https://github.com/jackopenn/dotfiles.git ~/dotfiles
cd ~/dotfiles

# Symlink everything to ~
# --no-folding links individual files instead of whole directories, so apps
# that write machine-specific files into ~/.config/<app> don't write into this repo
stow --no-folding .

# Initialize Git LFS
git lfs install

# Install Rex's terminfo entry and ssh guard
rex terminfo setup
```

After setup:

- Open Neovim once to bootstrap Lazy.nvim and install the configured plugins and language servers.
- Open AeroSpace and grant the requested macOS Accessibility permission.
- In Rex's settings, make Option act as Alt (Neovim uses `Alt-h/j/k/l` to move between splits).

## Uninstall

```bash
cd ~/dotfiles
stow -D .
```

## What's Included

- Shell: `.zshrc`
- Neovim: `.config/nvim/`
- Git: `.gitconfig`
- AeroSpace: `.aerospace.toml`
- Ghostty: `.config/ghostty/`
