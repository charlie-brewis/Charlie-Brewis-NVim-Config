#!/usr/bin/env bash

set -euo pipefail

REPO="https://github.com/charlie-brewis/Charlie-Brewis-NVim-Config.git"
CONFIG_DIR="${XDG_CONFIG_HOME:-$HOME/.config}/nvim"

TREESITTER_VERSION="0.27.2"
INSTALL_DIR="$HOME/.local/bin"
TREESITTER_BINARY="$INSTALL_DIR/tree-sitter"

export PATH="$INSTALL_DIR:$PATH"

# --------------------------------------------------
# Check dependencies
# --------------------------------------------------

MISSING=()

check_dependencies() {
    echo "Checking dependencies..."

    for dependency in git curl unzip nvim; do
        if ! command -v "$dependency" >/dev/null 2>&1; then
            MISSING+=("$dependency")
            echo "  Missing: $dependency"
        else
            echo "  Found: $dependency"
        fi
    done

    if command -v tree-sitter >/dev/null 2>&1 &&
       [[ "$(tree-sitter --version | awk '{print $NF}')" == "$TREESITTER_VERSION" ]]; then
        echo "  Found: Tree-sitter $TREESITTER_VERSION"
    else
        MISSING+=("tree-sitter")
        echo "  Missing: Tree-sitter $TREESITTER_VERSION"
    fi
}

# --------------------------------------------------
# Install dependencies
# --------------------------------------------------

install_dependencies() {
    case "$(uname -s)" in
        Linux)
            sudo apt-get update
            sudo apt-get install -y "${MISSING[@]/tree-sitter/}"
            ;;
        Darwin)
            brew install git curl unzip neovim
            ;;
        *)
            echo "Unsupported operating system."
            exit 1
            ;;
    esac
}

# --------------------------------------------------
# Install Tree-sitter CLI
# --------------------------------------------------

install_treesitter_cli() {
    local architecture

    case "$(uname -m)" in
        x86_64)
            architecture="x64"
            ;;
        aarch64|arm64)
            architecture="arm64"
            ;;
        *)
            echo "Unsupported architecture: $(uname -m)"
            exit 1
            ;;
    esac

    local temp_dir
    temp_dir=$(mktemp -d)
    trap 'rm -rf "$temp_dir"' RETURN

    local url="https://github.com/tree-sitter/tree-sitter/releases/download/v${TREESITTER_VERSION}/tree-sitter-cli-$( [[ "$(uname -s)" == "Darwin" ]] && echo macos || echo linux )-${architecture}.zip"

    echo "Downloading Tree-sitter CLI $TREESITTER_VERSION..."

    curl -fL "$url" -o "$temp_dir/tree-sitter.zip"
    unzip -o "$temp_dir/tree-sitter.zip" -d "$temp_dir"

    mkdir -p "$INSTALL_DIR"
    install -m 755 "$temp_dir/tree-sitter" "$TREESITTER_BINARY"

    echo "Tree-sitter CLI installed:"
    "$TREESITTER_BINARY" --version
}

# --------------------------------------------------
# Main installation
# --------------------------------------------------

check_dependencies

if [[ ${#MISSING[@]} -gt 0 ]]; then
    echo
    echo "Missing dependencies:"
    printf '  - %s\n' "${MISSING[@]}"

    echo
    read -r -p "Install missing dependencies? [y/N] " response

    case "$response" in
        [yY]|[yY][eE][sS])
            install_dependencies
            install_treesitter_cli
            ;;
        *)
            echo "Installation cancelled."
            exit 1
            ;;
    esac
else
    echo
    echo "All dependencies are satisfied."
fi

# --------------------------------------------------
# Persist PATH for future terminal sessions
# --------------------------------------------------

path_line='export PATH="$HOME/.local/bin:$PATH"'
for rc_file in "$HOME/.zshrc" "$HOME/.bashrc"; do
    if ! grep -Fqx -- "$path_line" "$rc_file" 2>/dev/null; then
        printf '\n# User-installed command-line tools\n%s\n' "$path_line" >> "$rc_file"
        echo "Updated PATH in $rc_file"
    fi
done

# --------------------------------------------------
# Check existing configuration
# --------------------------------------------------

echo
echo "Checking Neovim configuration..."

if [[ -d "$CONFIG_DIR/.git" ]]; then
    echo "Neovim configuration already installed."
    exit 0
fi

if [[ -e "$CONFIG_DIR" ]]; then
    BACKUP="${CONFIG_DIR}.backup.$(date +%Y%m%d%H%M%S)"

    echo "Existing configuration found."
    echo "Backing up to: $BACKUP"

    mv "$CONFIG_DIR" "$BACKUP"
fi

mkdir -p "$(dirname "$CONFIG_DIR")"

echo "Cloning Neovim configuration..."
git clone "$REPO" "$CONFIG_DIR"

echo
echo "Neovim configuration installed successfully!"
echo "Run :checkhealth inside Neovim to verify your setup."
