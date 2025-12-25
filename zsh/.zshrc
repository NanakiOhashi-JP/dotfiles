# --- 0. WSL Path Priority (prevent Windows binaries from shadowing Linux ones) ---
if [[ "$(uname -r)" == *microsoft* ]] || [[ "$(uname -r)" == *WSL* ]]; then
    # Prepend Linux conda to PATH before Windows paths
    if [[ -d "$HOME/miniconda3/bin" ]]; then
        export PATH="$HOME/miniconda3/bin:$PATH"
    fi
fi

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
# Miniconda手動インストール版のパス設定
if [[ -d "$HOME/miniconda3/bin" ]]; then
    # >>> conda initialize >>>
    __conda_setup="$("$HOME/miniconda3/bin/conda" 'shell.zsh' 'hook' 2> /dev/null)"
    if [ $? -eq 0 ]; then
        eval "$__conda_setup"
    else
        if [ -f "$HOME/miniconda3/etc/profile.d/conda.sh" ]; then
            . "$HOME/miniconda3/etc/profile.d/conda.sh"
        else
            export PATH="$HOME/miniconda3/bin:$PATH"
        fi
    fi
    unset __conda_setup
    # <<< conda initialize <<<
fi

# (base) を自動で有効化したくない場合
export CONDA_AUTO_ACTIVATE_BASE=false

# Conda初期化ブロック (conda init によって自動生成される部分があれば、それも有効になります)

# --- 6. Load Local Configuration (Git管理外) ---
[ -f ~/.zshrc.local ] && source ~/.zshrc.local