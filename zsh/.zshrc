# --- 1. Homebrew Path Setup ---
if [[ "$(uname)" == "Darwin" ]]; then
    if [[ -f /opt/homebrew/bin/brew ]]; then
        eval "$(/opt/homebrew/bin/brew shellenv)"
    elif [[ -f /usr/local/bin/brew ]]; then
        eval "$(/usr/local/bin/brew shellenv)"
    fi
elif [[ -f /home/linuxbrew/.linuxbrew/bin/brew ]]; then
    eval "$(/home/linuxbrew/.linuxbrew/bin/brew shellenv)"
fi

# --- 2. Basic Settings ---
export LANG=en_US.UTF-8
HISTFILE=~/.zsh_history
HISTSIZE=10000
SAVEHIST=10000
setopt SHARE_HISTORY
setopt HIST_IGNORE_DUPS

# --- 3. Completions ---
if type brew &>/dev/null; then
  FPATH=$(brew --prefix)/share/zsh/site-functions:$FPATH
  autoload -Uz compinit
  compinit
fi

# --- 4. Init Tools ---
if command -v starship &> /dev/null; then
    eval "$(starship init zsh)"
fi
if command -v fnm &> /dev/null; then
    eval "$(fnm env --use-on-cd)"
fi

# --- 5. Load Aliases ---
[ -f "$HOME/.zsh_aliases" ] && source "$HOME/.zsh_aliases"

# --- uv setup ---
# uvの補完機能を有効化
if command -v uv &> /dev/null; then
    eval "$(uv generate-shell-completion zsh)"
fi

# --- Conda setup ---
# 1. Brew版 (Mac / formula)
if command -v brew &> /dev/null && [[ -d "$(brew --prefix miniconda 2>/dev/null)/bin" ]]; then
    source "$(brew --prefix miniconda)/bin/activate"
# 1b. Homebrew Cask版 (Mac)
elif [[ -d "/opt/homebrew/Caskroom/miniconda/base/bin" ]]; then
    export PATH="/opt/homebrew/Caskroom/miniconda/base/bin:$PATH"
elif [[ -d "/usr/local/Caskroom/miniconda/base/bin" ]]; then
    export PATH="/usr/local/Caskroom/miniconda/base/bin:$PATH"
# 2. 手動インストール版 (WSL/Linux)
elif [[ -d "$HOME/miniconda3/bin" ]]; then
    export PATH="$HOME/miniconda3/bin:$PATH"
fi

# (base) を自動で有効化したくない場合
export CONDA_AUTO_ACTIVATE_BASE=false

# Conda初期化ブロック (conda init によって自動生成される部分があれば、それも有効になります)