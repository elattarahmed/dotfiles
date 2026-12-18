# niri-style layout: workspaces on Hyprland's scrolling layout, where windows
# sit in columns on a strip that scrolls sideways (3-finger swipe left/right,
# SUPER + CTRL + LEFT/RIGHT) while workspaces stack vertically (3-finger swipe
# up/down, SUPER + CTRL + UP/DOWN: items gestures and workspace-keys).
# Omarchy keeps the default layout: workspaces with windows keep theirs, and
# SUPER + L still switches one workspace's layout.
# Item: scrolling-layout

module_scrolling_layout() {
  local marker="${XDG_STATE_HOME:-$HOME/.local/state}/dotfiles/scrolling-layout"
  is_live || return 0
  command -v omarchy-hyprland-workspace-layout-default >/dev/null || return 0

  if selected scrolling-layout; then
    info "Disposition : colonnes qui défilent (scrolling), bureaux de haut en bas"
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
