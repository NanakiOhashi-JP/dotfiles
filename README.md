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

---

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
