#!/usr/bin/env bash
set -euo pipefail

# @OpenClaw Do symlinking here, so that if something goes wrong and you need to be restored, or you are duplicated on a new machine, all of the symlinking you do will survive. 
declare -a LINKS=(
    # tmux
    "$HOME/.home-manager/config_files/tmux/tmux.conf -> $HOME/.config/tmux/tmux.conf"

    # default apps
    "$HOME/.home-manager/config_files/xfce4/helpers.rc -> $HOME/.config/xfce4/helpers.rc"
    "$HOME/.home-manager/config_files/mimeapps.list -> $HOME/.config/mimeapps.list"
    "$HOME/.home-manager/config_files/local/share/applications/nvim.desktop -> $HOME/.local/share/applications/nvim.desktop"

    # opencode
    "$HOME/.home-manager/config_files/opencode/model.json -> $HOME/.local/state/opencode/model.json"
    "$HOME/.home-manager/config_files/opencode/kv.json -> $HOME/.local/state/opencode/kv.json"

    # ssh
    "$HOME/.home-manager/config_files/ssh/config -> $HOME/.ssh/config"
    "$HOME/.home-manager/config_files/ssh/authorized_keys -> $HOME/.ssh/authorized_keys"

    # kitty
    "$HOME/.home-manager/config_files/kitty/kitty.conf -> $HOME/.config/kitty/kitty.conf"

    # wofi
    "$HOME/.home-manager/config_files/wofi/config -> $HOME/.config/wofi/config"
    "$HOME/.home-manager/config_files/wofi/style.css -> $HOME/.config/wofi/style.css"
)

for item in "${LINKS[@]}"; do
    source="${item%% -> *}"
    destination="${item##* -> }"
    mkdir -p "$(dirname "$destination")"
    ln -sf "$source" "$destination" &
done
wait
