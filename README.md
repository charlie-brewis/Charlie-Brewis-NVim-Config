# NVim Configuration Package

My personal Neovim configuration, maintained in a repository for easy transfer between machines.

Follows standard Neovim configuration conventions so should mostly work out of the box.

## Installation

Download and run the installation script:

```bash
chmod +x ./install.sh
./install.sh
```

The script will:

1. Check for required dependencies (git, curl, unzip, tree-sitter CLI, etc)
2. Prompt to install any missing dependencies
3. Install missing system dependencies (apt for Linux Mint; Homebrew for macOS)
4. Install Tree-sitter CLI version 0.27.2 if required
5. Check whether a Neovim configuration already exists
6. Back up any existing configuration before cloning this repository

The configuration is installed to `~/.config/nvim`, respecting `XDG_CONFIG_HOME` if configured.

If this configuration is already installed, the script will exit without making any changes.

## Post-Installation

Open Neovim and run:

```bash
:checkhealth
```

This will help identify any remaining configuration or environment issues.
