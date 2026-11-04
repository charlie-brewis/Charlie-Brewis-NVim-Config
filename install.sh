#!/usr/bin/env bash

set -euo pipefail

REPO="git@github.com:charlie-brewis/Charlie-Brewis-NVim-Config.git"

CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"

if [ -d "$CONFIG_DIR/.git" ]; then
	echo "Neovim configuration already installed."
	exit 0
fi

if [ -e "$CONFIG_DIR" ]; then 
	BACKUP="${CONFIG_DIR}.backup.$(date +%Y%m%d%H%M%S)"

	echo "Existing configuration found."
	echo "Backing up to: $BACKUP"

	mv "$CONFIG_DIR" "$BACKUP"
fi
