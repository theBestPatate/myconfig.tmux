# My TMUX config

This is my current tmux config. Feel free to copy,change it as I did myself from other conf.

> TLDR:
- Vim based pane motion
- Catpuccin theme
- Bar
- Prefix: `<C-b>`

# Installation

1) Install Tmux with your package manager.
For debian-based distro(ubuntu, pop-os ...)

```bash
sudo apt install tmux
```

2) Clone this repo into .config/tmux directory

```bash
git clone https://github.com/theBestPatate/myconfig.tmux.git ~/.config/tmux
```

3) Install the config with make

```bash
cd ~/.config/tmux
make install
```

`make install` backs up any existing `~/.config/tmux/tmux.conf` to `~/.tmux/backups/` before overwriting it, installs the config, and clones TPM into `~/.tmux/plugins/tpm` if it is not already there.

Other targets:

- `make backup`: back up the current config without installing.
- `make reload`: source the installed config in the running tmux session.

## Install TPM (Tmux Plugin Manager)

TPM is cloned by `make install`. To do it manually:

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
```

## Install Plugins

- **Install Plugins**: After starting tmux, press `<C-b> I` (Control + b followed by I) to install the plugins.
(Capitatlisation is important)

## Usage

- **Prefix Key**: The prefix key is set to `C-b` (Control + b).
- **Reload Configuration**: Press `<C-b> r` to reload the tmux configuration.
- **Create New SSH Window**: Press `<C-b> S` to open a new window for SSH.

## Configuration Overview

- **Mouse Support**: Enables mouse support for easier pane management.
- **Default Shell**: Sets the default shell to bash.
- **Pane Titles**: Configures titles for each pane.
- **1-Based Indexing**: Changes pane indexing to start from 1.
- **Truecolor Support**: Enables true color support.
- **Clipboard**: Forwards clipboard writes from tmux and apps inside it (like nvim) to the local terminal via OSC 52.

## Customization

Feel free to modify the configuration to suit your preferences.

## Acknowledgments

- Catppuccin Theme
- TMUX Plugin Manager (TPM)
