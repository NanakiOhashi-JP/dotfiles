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

BREWFILE="$DOTFILES_DIR/homebrew/Brewfile"
echo "📦 Installing apps... (Brewfile: $BREWFILE)"

# Sanity checks before running brew bundle
if [ ! -f "$BREWFILE" ]; then
    echo "❌ Brewfile not found: $BREWFILE"
    echo "   Fix: git checkout -- homebrew/Brewfile"
    exit 1
fi

if ! grep -q '[^[:space:]]' "$BREWFILE"; then
    echo "❌ Brewfile is empty or contains only whitespace: $BREWFILE"
    echo "   Fix: git checkout -- homebrew/Brewfile"
    exit 1
fi

brew bundle --file "$BREWFILE"

# Verify stow is available after brew bundle
if ! command -v stow &> /dev/null; then
    echo "❌ stow not found after 'brew bundle'."
    echo "   Brewfile may not have been parsed correctly (bundle list may be empty)."
    echo "   Diagnose with:"
    echo "     brew bundle list --file \"$BREWFILE\""
    echo "     brew bundle --file \"$BREWFILE\" --verbose"
    echo "   Or install directly:"
    echo "     brew install stow"
    exit 1
fi

# --- Linux (WSL) 専用設定 ---
if [ "$(uname)" != "Darwin" ]; then
    # Zshのインストール
    if ! command -v zsh &> /dev/null; then
        if command -v apt &> /dev/null; then
            echo "🐚 Installing Zsh..."
            sudo apt update
            sudo apt install -y zsh
        else
            echo "⚠️  zsh not found, but apt is unavailable. Skipping zsh install."
        fi
    else
        echo "✅ Zsh is already installed."
    fi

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

    # Locale の設定 (Perlの警告対策)
    if ! locale -a | grep -qi "en_US.utf8"; then
        if command -v apt &> /dev/null; then
            echo "🌍 Generating en_US.UTF-8 locale..."
            sudo apt install -y locales
            sudo locale-gen en_US.UTF-8
            sudo update-locale LANG=en_US.UTF-8
        fi
    fi

    # --- 追加: Minicondaのインストール (Linux/WSL用) ---
    # WSLではWindowsのcondaが見つかる可能性があるため、Linux版の存在を直接チェック
    if [[ ! -f "$HOME/miniconda3/bin/conda" ]]; then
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