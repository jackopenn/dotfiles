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

# Symlink every package into ~ (or name some, e.g. `stow zsh git nvim`)
stow */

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

## Layout

Each top-level folder is a Stow package for one app. Inside a package, files
mirror their path under `~`, with `dot-` standing in for the leading `.` so
nothing in the repo is hidden:

| Package | Repo path | Linked to |
| --- | --- | --- |
| `aerospace` | `aerospace/dot-aerospace.toml` | `~/.aerospace.toml` |
| `git` | `git/dot-gitconfig` | `~/.gitconfig` |
| `nvim` | `nvim/dot-config/nvim/` | `~/.config/nvim/` |
| `rex` | `rex/dot-config/rex/init.lua` | `~/.config/rex/init.lua` |
| `zsh` | `zsh/dot-zshrc` | `~/.zshrc` |

`.stowrc` holds the flags, so plain `stow` picks them up when run from this folder:

- `--dotfiles` turns `dot-` into `.` when linking.
- `--no-folding` links individual files instead of whole directories, so apps
  that write machine-specific files into `~/.config/<app>` don't write into this repo.
- `--target=~` links into the home folder wherever the repo is cloned.

To add an app, make a folder named after it, mirror the paths under `~` inside it
(`dot-config/<app>/…` for `~/.config/<app>/…`), and run `stow <app>`.

## Uninstall

```bash
cd ~/dotfiles
stow -D */          # or one package: stow -D rex
```
