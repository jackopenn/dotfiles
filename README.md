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
brew install --cask aerospace git-credential-manager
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

## Keybind Philosophy

One modifier per layer, and the same keys for the same idea at every layer:

| Layer | Modifier | Owner | Examples |
| --- | --- | --- | --- |
| Windows and workspaces | `Ctrl` | AeroSpace | `Ctrl-h/j/k/l` focus window, `Ctrl-Shift-h/j/k/l` move window, `Ctrl-1..9` workspace |
| Inside an app | `Cmd` | the app (Rex, Chrome, …) | `Cmd-t` tab, `Cmd-w` close, `Cmd-1..9` tab N |
| Inside Neovim | `Alt` / `Space` leader | Neovim | `Alt-h/j/k/l` focus split, `<leader>ff` find files |

Directions are always `h/j/k/l`, and adding `Shift` moves the thing instead of
focusing it. Because AeroSpace takes `Ctrl` globally, apps should not use it
for their own shortcuts. In the terminal, plain `Ctrl` still reaches programs
(`Ctrl-c`, `Ctrl-r`, …) apart from the keys AeroSpace grabs.

### Rex panes and Neovim splits

Rex panes and Neovim splits are kept separate: `Cmd` moves between Rex panes,
`Alt` moves between Neovim splits.

| Key | Action |
| --- | --- |
| `Cmd-h/j/k/l` | Focus the Rex pane in that direction |
| `Cmd-Shift-h/j/k/l` | Move the pane |
| `Cmd-r` | Resize mode: `h/j/k/l` resize (with `Shift` for bigger steps), `=` balance, `Esc`/`Enter` to leave |
| `Cmd-s` | Change session (default `Cmd-k` is now navigate up) |
| `Cmd-d` / `Cmd-Shift-d` | Split right / down (Rex default) |
| `Cmd-Shift-Enter` | Zoom pane (Rex default) |
| `Alt-h/j/k/l` | Focus the Neovim split in that direction |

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
- Rex: `.config/rex/init.lua`
