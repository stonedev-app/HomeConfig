# === 環境変数・PATH関連 ===
# brewパス設定
eval "$(/opt/homebrew/bin/brew shellenv)"
# claudeパス設定
export PATH="$HOME/.local/bin:$PATH"

# === エイリアス ===
# ESP32(Rust)開発用の環境変数を読み込むエイリアス
alias get_esprs='. $HOME/export-esp.sh'
# Zephyr仮想環境を有効化するエイリアス
alias get_zephyr='. $HOME/zephyrproject/.venv/bin/activate'

# === 関数 ===
# Zephyr の hello_world をひな形にして、新しいアプリを作る
# 使い方: new_zephyr <アプリ名> [作業フォルダ名(省略時は work)]
new_zephyr() {
  local work="$HOME/zephyrproject/${2:-work}"
  local dir="$work/$1"
  if [ -e "$dir" ]; then
    printf '\033[31mnew_zephyr: error:\033[0m %s already exists\n  -> %s\n' "$1" "$dir" >&2
    return 1
  fi
  mkdir -p "$work" &&
  cp -r "$HOME/zephyrproject/zephyr/samples/hello_world" "$dir" &&
  rm -f "$dir/tests.yaml" "$dir/sample.yaml" "$dir/README.rst" "$dir/.DS_Store"
}

# === 補完設定 ===
# 補完システムの初期化
autoload -Uz compinit
compinit
# 補完時に大文字小文字を区別しない
zstyle ':completion:*' matcher-list 'm:{a-zA-Z}={A-Za-z}'
# sshで~/.ssh/configのHost名一覧を表示
function _ssh {
  compadd $(grep -F 'Host ' ~/.ssh/config | awk '{print $2}' | grep -v '\*' | sort)
}
# eim（ESP-IDF Installation Manager）の補完
eval "$(eim completions zsh)"
# uv uvx Shell autocompletion
eval "$(uv generate-shell-completion zsh)"
eval "$(uvx --generate-shell-completion zsh)"
# veryl verylup の補完
eval "$(verylup completion zsh veryl)"
eval "$(verylup completion zsh verylup)"

# === プロンプト設定 ===
# プロンプトの表示形式を作業ディレクトリにする
PROMPT='%~ %# '

# === その他アプリケーション設定
# Set up fzf key bindings and fuzzy completion
source <(fzf --zsh)
# Set up fnm
eval "$(fnm env --use-on-cd --shell zsh)"

#THIS MUST BE AT THE END OF THE FILE FOR SDKMAN TO WORK!!!
export SDKMAN_DIR="$HOME/.sdkman"
[[ -s "$HOME/.sdkman/bin/sdkman-init.sh" ]] && source "$HOME/.sdkman/bin/sdkman-init.sh"
