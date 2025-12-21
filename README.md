# Dotfiles

**macOS** と **Windows (WSL 2)** 両方に対応した、再現性の高い開発環境設定です。
**GNU Stow** によるシンボリックリンク管理と、**Homebrew** によるパッケージ管理を組み合わせています。

![Badge](https://img.shields.io/badge/managed%20with-GNU%20Stow-blue)
![Badge](https://img.shields.io/badge/shell-zsh-green)

## 🛠 技術スタック / 特徴

* **OS:** macOS (Apple Silicon/Intel) / Windows (WSL 2 Ubuntu) 完全対応
* **Shell:** Zsh + [Starship](https://starship.rs/) (高速・高機能プロンプト)
* **Package Manager:** [Homebrew](https://brew.sh/) (Brewfileによるコード管理)
* **Terminal:**
    * **macOS:** [Ghostty](https://mitchellh.com/ghostty)
    * **Windows:** Windows Terminal (Ghosttyライクな見た目に設定)
* **Languages & Runtimes:**
    * **Python:** Miniconda + [uv](https://github.com/astral-sh/uv) (爆速環境構築)
    * **Node.js:** [fnm](https://github.com/Schniz/fnm) (Fast Node Manager)
    * **Others:** Go, Rust, C/C++ (GCC/Clang)
* **Editor:** VSCode (設定の同期機能 + WSL拡張機能を使用)

## 📂 ディレクトリ構成

```text
~/dotfiles
├── homebrew/
│   └── Brewfile           # アプリ・ツールの定義ファイル
├── zsh/
│   ├── .zshrc             # シェル設定本体
│   └── .zsh_aliases       # エイリアス定義
├── ghostty/
│   └── config             # ターミナル設定 (~/.config/ghostty へリンク)
├── git/
│   ├── .gitconfig         # Git設定
│   └── .gitignore_global  # グローバルな除外設定
├── scripts/
│   └── install.sh         # 初回セットアップ用スクリプト
└── README.md

```

---

## 🚀 インストール手順 (Installation)

### 1. 事前準備 (Prerequisites)

リポジトリをクローンする前に、各OSで以下の準備を行ってください。

#### 🍎 macOS の場合

Xcode Command Line Tools と Homebrew をインストールします。

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL [https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh](https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh))"

```

#### 🪟 Windows (WSL 2) の場合

1. **WSL 2 (Ubuntu)** をセットアップします (`wsl --install`)。
2. Ubuntu 内に **Homebrew (Linuxbrew)** をインストールします。
```bash
/bin/bash -c "$(curl -fsSL [https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh](https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh))"
# ※ インストール完了後に表示される手順に従ってパスを通してください

```


3. **Git** をインストールします。
```bash
sudo apt update && sudo apt install git -y

```



### 2. セットアップ実行 (Setup)

リポジトリをクローンし、インストールスクリプトを実行します。

```bash
# ホームディレクトリにクローン
git clone [https://github.com/YOUR_USERNAME/dotfiles.git](https://github.com/YOUR_USERNAME/dotfiles.git) ~/dotfiles

# セットアップスクリプトの実行
cd ~/dotfiles
chmod +x scripts/install.sh
./scripts/install.sh

```

**スクリプトが行うこと:**

1. **アプリの一括インストール:** `Brewfile` に基づきツールをインストールします（OS判定あり）。
* Mac: CLIツール + GUIアプリ (Cask)
* WSL: CLIツール + Miniconda (手動インストール自動化)


2. **設定の反映:** GNU Stow を使い、`.zshrc` などのシンボリックリンクを貼ります。
3. **シェルの変更:** デフォルトシェルを `zsh` に変更します。

---

## ⚙️ インストール後の手動設定 (Post-Install)

スクリプト完了後、ターミナルを再起動し、以下の設定を行ってください。

### 1. Node.js の有効化

管理ツール `fnm` は入っていますが、Node.js本体はまだ入っていません。

```bash
fnm install --lts

```

### 2. VSCode の設定

* **設定の同期:** GitHubアカウントでログインし、「設定の同期 (Settings Sync)」を有効化してください。
* **WSL拡張機能:** Windowsで使用する場合、拡張機能「WSL」をインストールし、常に `code .` でWSLモードで起動してください。

### 3. フォント設定 (Windowsのみ)

macOSは自動でインストールされますが、Windowsでは手動設定が必要です。

1. [Hack Nerd Font](https://www.nerdfonts.com/font-downloads) をダウンロードしてWindowsにインストール。
2. Windows Terminal の設定で、フォントを `Hack Nerd Font Mono` に指定。

### 4. Git ユーザー設定 (初回のみ)

```bash
git config --global user.name "あなたの名前"
git config --global user.email "your@email.com"

```

---

## 📝 運用方法 (Usage)

### 設定を変更する場合

`~/dotfiles` 内のファイルを編集し、Gitでプッシュしてください。

```bash
code ~/dotfiles/zsh/.zsh_aliases
# 編集後...
git add .
git commit -m "エイリアスを追加"
git push

```

### 新しいツールを追加する場合

`~/dotfiles/homebrew/Brewfile` に追記し、以下を実行します。

```bash
brew bundle --file ~/dotfiles/homebrew/Brewfile

```

---

## 📄 License

MIT License

```

```
