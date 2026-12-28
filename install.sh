#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")"

link() {  # link <path in repo> <target>
  local src=$PWD/$1
  [[ $2 -ef $src ]] && return 0
  mkdir -p "$(dirname "$2")"
  if [[ -L $2 && ! -e $2 ]]; then
    rm "$2"                          # broken old link
  elif [[ -e $2 || -L $2 ]]; then
    mv "$2" "$2.bak.$(date +%s)"
  fi
  ln -s "$src" "$2"
  echo "linked $2"
}

link bashrc/.bash_profile "$HOME"/.bash_profile
link bashrc/.bashrc "$HOME"/.bashrc
link fastfetch "$HOME"/.config/fastfetch
link fish "$HOME"/.config/fish
link foot "$HOME"/.config/foot
link fooyin "$HOME"/.config/fooyin
link git/.gitconfig "$HOME"/.gitconfig
link git/.gitconfig-secondary "$HOME"/.gitconfig-secondary
link kitty "$HOME"/.config/kitty
link lazygit "$HOME"/.config/lazygit
link mpv "$HOME"/.config/mpv
link niri "$HOME"/.config/niri
link noctalia "$HOME"/.config/noctalia
link nvim "$HOME"/.config/nvim
link nvim/.stylua.toml "$HOME"/.stylua.toml
link ohmyposh "$HOME"/.config/ohmyposh
link rmpc "$HOME"/.config/rmpc
link scripts/bin/figlet.sh "$HOME"/.local/bin/figlet.sh
link scripts/bin/fzf-preview.sh "$HOME"/.local/bin/fzf-preview.sh
link scripts/bin/shell "$HOME"/.local/bin/shell
link scripts/bin/zen_sync.sh "$HOME"/.local/bin/zen_sync.sh
link scripts/bin/update_theme "$HOME"/.local/bin/update_theme
link scripts/bin/raise-cycle-or-spawn.sh "$HOME"/.local/bin/raise-cycle-or-spawn.sh
link scripts/bin/generate-obsidian-theme.sh "$HOME"/.local/bin/generate-obsidian-theme.sh
link scripts/bin/generate-pr-description.sh "$HOME"/.local/bin/generate-pr-description.sh
link scripts/bin/build "$HOME"/.local/bin/build
link scripts/bin/dev "$HOME"/.local/bin/dev
link scripts/bin/ai "$HOME"/.local/bin/ai
link scripts/bin/tmux_node_dev "$HOME"/.local/bin/tmux_node_dev
link scripts/bin/fzf_listoldfiles.sh "$HOME"/.local/bin/fzf_listoldfiles.sh
link scripts/bin/organize_books.py "$HOME"/.local/bin/organize_books.py
link scripts/bin/.ruff_cache/0.15.7/6928216545103866721 "$HOME"/.local/bin/.ruff_cache/0.15.7/6928216545103866721
link scripts/bin/.ruff_cache/CACHEDIR.TAG "$HOME"/.local/bin/.ruff_cache/CACHEDIR.TAG
link scripts/bin/.ruff_cache/.gitignore "$HOME"/.local/bin/.ruff_cache/.gitignore
link tmux "$HOME"/.config/tmux
link VSCodium "$HOME"/.config/VSCodium
link yazi "$HOME"/.config/yazi
link zed "$HOME"/.config/zed
