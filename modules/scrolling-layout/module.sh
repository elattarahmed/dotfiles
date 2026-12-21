# Workspaces on Hyprland's scrolling layout, going downwards: each window is a
# page below the others (3-finger swipe up/down, SUPER + CTRL + UP/DOWN) while
# workspaces sit side by side (3-finger swipe left/right, SUPER + CTRL +
# LEFT/RIGHT: items gestures and workspace-keys). The item vertical-workspaces
# swaps the two ways; the hyprland module writes it in hypr/dotfiles.lua.
# Omarchy keeps the default layout: workspaces with windows keep theirs, and
# SUPER + L still switches one workspace's layout.
# Item: scrolling-layout

module_scrolling_layout() {
  local marker="${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles/scrolling-layout"
  is_live || return 0
  command -v omarchy-hyprland-workspace-layout-default >/dev/null || return 0

  if selected scrolling-layout; then
    if selected vertical-workspaces; then
      info "Disposition : une page par fenêtre, vers la droite · bureaux l'un au-dessus de l'autre"
    else
      info "Disposition : une page par fenêtre, vers le bas · bureaux côte à côte"
    fi
    if [[ $(omarchy-hyprland-workspace-layout-default) == scrolling ]]; then
      ok "déjà la disposition par défaut"
    elif omarchy-hyprland-workspace-layout-default scrolling >/dev/null; then
      mkdir -p "$(dirname "$marker")" && touch "$marker"
      ok "disposition par défaut : scrolling (les bureaux qui ont des fenêtres gardent la leur · Super+L pour changer)"
    else
      warn "impossible de changer la disposition : omarchy hyprland workspace layout default scrolling"
    fi
  elif [[ -f $marker ]]; then
    # Only undone when this item set it
    if [[ $(omarchy-hyprland-workspace-layout-default) == scrolling ]]; then
      omarchy-hyprland-workspace-layout-default dwindle >/dev/null && ok "disposition par défaut rendue à dwindle"
    fi
    rm -f "$marker"
  fi
}
