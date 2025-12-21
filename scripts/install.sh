#!/bin/bash
set -e

cd "$(dirname "$0")/.."
DOTFILES_DIR=$(pwd)

echo "🚀 Starting Setup..."

# Homebrew Check & Install
if ! command -v brew &> /dev/null; then
    echo "❌ Homebrew not found."
    exit 1
fi

echo "📦 Installing apps..."
brew bundle --file "$DOTFILES_DIR/homebrew/Brewfile"

# --- Linux (WSL) 専用設定 ---
if [ "$(uname)" != "Darwin" ]; then
    # GCC (build-essential) が入ってなければ入れる
    if ! command -v gcc &> /dev/null; then
        if command -v apt &> /dev/null; then
            echo "🔧 Installing build-essential (GCC)..."
            sudo apt update
            sudo apt install -y build-essential
        else
            echo "⚠️  gcc not found, but apt is unavailable. Skipping build-essential install."
        fi
    fi

    # --- 追加: Minicondaのインストール (Linux/WSL用) ---
    if ! command -v conda &> /dev/null; then
        echo "🐍 Installing Miniconda manually for Linux..."
        mkdir -p "$HOME/miniconda3"
        wget https://repo.anaconda.com/miniconda/Miniconda3-latest-Linux-x86_64.sh -O ~/miniconda.sh
        bash ~/miniconda.sh -b -u -p "$HOME/miniconda3"
        rm ~/miniconda.sh

        # Condaの初期化 (zsh)
        "$HOME/miniconda3/bin/conda" init zsh
    else
        echo "✅ Miniconda is already installed."
    fi
fi
# ---------------------------

echo "🔗 Linking files..."
stow -v zsh

# Ghostty Link (Make dir if not exists)
mkdir -p "$HOME/.config/ghostty"
ln -sf "$DOTFILES_DIR/ghostty/config" "$HOME/.config/ghostty/config"

# Change Shell to zsh
if [ "$SHELL" != "$(which zsh)" ]; then
    echo "🐚 Changing shell to zsh..."
    chsh -s "$(which zsh)"
fi

echo "✅ Done! Restart terminal."