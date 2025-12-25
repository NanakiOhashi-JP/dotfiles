# Dotfiles

**macOS** と **Windows (WSL 2)** の両方で、完全に同じ操作感を実現する開発環境設定です。
**GNU Stow** による管理と、**Homebrew** によるパッケージ管理をベースに構築しています。

![Badge](<https://img.shields.io/badge/OS-macOS%20%7C%20Windows(WSL2)-lightgrey>)
![Badge](https://img.shields.io/badge/Shell-Zsh%20%2B%20Starship-blue)
![Badge](https://img.shields.io/badge/Manager-GNU%20Stow-green)

## 🛠 Features

- **Cross Platform:** macOS と Windows (WSL 2 Ubuntu) で共通の `.zshrc` を使用。
- **Shell Environment:** Zsh + [Starship](https://starship.rs/) による高速・高機能なプロンプト。
- **Package Management:** [Homebrew](https://brew.sh/) (via `Brewfile`) でツールを一元管理。
- **Terminal:**
  - **macOS:** [Ghostty](https://mitchellh.com/ghostty)
  - **Windows:** Windows Terminal (Ghostty ライクな見た目に設定推奨)
- **Dev Environment:**
  - **Python:** Miniconda (環境分離) + [uv](https://github.com/astral-sh/uv) (高速パッケージ管理)
  - **Node.js:** [fnm](https://github.com/Schniz/fnm) (Fast Node Manager)
  - **C/C++:** GCC (Linux) / Clang (macOS)
- **Editor:** VSCode (Settings Sync & WSL Extension)

---

## 📂 Directory Structure

```text
~/dotfiles
├── homebrew/
│   └── Brewfile           # アプリ・ツールのインストールリスト (OS分岐あり)
├── zsh/
│   ├── .zshrc             # シェル設定本体
│   └── .zsh_aliases       # エイリアス定義
├── ghostty/
│   └── config             # ターミナル設定 (~/.config/ghostty へリンク)
├── git/
│   ├── .gitconfig         # Git設定
│   └── .gitignore_global  # グローバルな除外設定
├── scripts/
│   └── install.sh         # 初回セットアップ用自動化スクリプト
└── README.md
```

---

## 🚀 Installation

### 1. Prerequisites (事前準備)

#### 🍎 macOS

Xcode Command Line Tools と Homebrew をインストールします。

```bash
xcode-select --install
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
```

#### 🪟 Windows (WSL 2)

1. **WSL 2 (Ubuntu)** をインストールします (`wsl --install`)。
2. Ubuntu 内に **Homebrew (Linuxbrew)** をインストールします。

```bash
/bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
# ※ インストール後に表示されるコマンドを実行してパスを通してください
```

3. **Git** と **GCC** をインストールします。

```bash
sudo apt update && sudo apt install git build-essential -y
```

### 2. Setup (セットアップ実行)

リポジトリをクローンし、インストールスクリプトを実行します。これだけで環境が整います。

```bash
# ホームディレクトリにクローン
git clone https://github.com/NanakiOhashi-JP/dotfiles.git ~/dotfiles

# セットアップスクリプトの実行
cd ~/dotfiles
chmod +x scripts/install.sh
./scripts/install.sh
```

**スクリプトの処理内容:**

1. `Brewfile` に基づき、Git, Starship, uv, fnm などを一括インストール。
2. WSL の場合のみ、Miniconda を公式インストーラーから自動セットアップ。
3. GNU Stow を使い、設定ファイル（zsh, git, ghostty）のシンボリックリンクを作成。
4. デフォルトシェルを `zsh` に変更。

---

## ⚙️ Post-Installation (インストール後の作業)

スクリプト完了後、ターミナルを再起動し、以下の設定を行ってください。

### 1. Node.js の有効化

`fnm` はインストールされていますが、Node.js 本体を入れる必要があります。

```bash
fnm install --lts
```

### 2. VSCode の設定

- **設定の同期:** GitHub アカウントでログインし、「設定の同期 (Settings Sync)」を有効化してください。
- **WSL ユーザー:** 拡張機能「WSL」をインストールし、常に `code .` で WSL モードで起動してください。

### 3. フォント設定 (Windows のみ)

macOS は自動でインストールされますが、Windows では手動設定が必要です。

1. [Hack Nerd Font](https://www.nerdfonts.com/font-downloads) をダウンロードして Windows にインストール。
2. Windows Terminal の設定で、フォントを `Hack Nerd Font Mono` に指定。

### 4. Git ユーザー設定 (初回のみ)

```bash
git config --global user.name "Your Name"
git config --global user.email "your@email.com"
```

### 5. Azure CLI 設定 (オプション)

Azure VM を操作するためのエイリアスを設定できます。

1. **Azure CLI のインストール確認:**

   ```bash
   brew bundle --file=~/dotfiles/homebrew/Brewfile
   ```

2. **ローカル設定ファイルの作成:**

   ```bash
   # ~/.zshrc.local に環境変数を設定 (Git管理外)
   echo 'export AZURE_RG_NAME="Your-Resource-Group"' >> ~/.zshrc.local
   echo 'export AZURE_VM_NAME="Your-VM-Name"' >> ~/.zshrc.local
   ```

3. **エイリアスの使用:**

   ```bash
   source ~/.zshrc  # 設定反映

   vm-on      # VM起動
   vm-off     # VM停止 (割り当て解除)
   vm-status  # VM状態確認
   ```

---

## 📝 Tips

### Python 環境の使い方 (Hybrid Workflow)

Miniconda で環境を作り、ライブラリ管理は高速な `uv` を使う構成になっています。

```bash
# 1. 環境作成 (Conda)
conda create -n my-env python=3.10
conda activate my-env

# 2. ライブラリ追加 (uv) -> pipより圧倒的に高速
uv pip install numpy pandas
```

### 設定を変更する場合

`~/dotfiles` 内のファイルを編集し、Git でプッシュしてください。

```bash
# 例: エイリアスを追加
code ~/dotfiles/zsh/.zsh_aliases
# 編集後...
git add .
git commit -m "Add new alias"
git push
```

---

## 📄 License

MIT License

---

### 更新手順

1.  VSCode で `README.md` を開きます。
2.  中身をすべて消して、上記のコードを貼り付けて保存します。
3.  以下のコマンドで GitHub に反映させます。

```bash
git add README.md
git commit -m "Update README: Final documentation for WSL/Mac setup"
git push

```
