# Several screens: `dotfiles-screens` (arrangement remembered for each set of
# screens, laptop / external / extend / mirror, presenting). SUPER + P and the
# plug-in handling are in hypr/dotfiles/screens.lua, the buttons in the
# dashboard's "Écrans" tab.
# Item: screens

module_screens() {
  local bin="$HOME/.local/bin/dotfiles-screens"
  local portal="$HOME/.config/hypr/xdph.conf"
  local ours="custom_picker_binary = $bin-picker"

  if ! selected screens; then
    if [[ -f $portal ]] && grep -qF "$ours" "$portal"; then
      backup "$portal"
      sed -i 's|^\( *\)custom_picker_binary = .*dotfiles-screens-picker$|\1custom_picker_binary = hyprland-preview-share-picker|' "$portal"
      ok "sélecteur de partage d'écran d'Omarchy rétabli"
    fi
    if [[ -f $bin ]]; then
      is_live && "$bin" present off >/dev/null 2>&1 || true
      rm -f "$bin" "$bin-picker"
      ok "dotfiles-screens retiré"
    fi
    return 0
  fi
  info "Écrans : disposition, modes et présentation"

  install_file "$DOTFILES_DIR/modules/screens/dotfiles-screens" "$bin" 755
  # The portal's setting takes a program, without arguments
  install_file "$DOTFILES_DIR/modules/screens/dotfiles-screens-picker" "$bin-picker" 755

  # Only Omarchy's own picker is replaced, never one chosen by hand
  if [[ -f $portal ]] && grep -qE '^ *custom_picker_binary = hyprland-preview-share-picker$' "$portal"; then
    backup "$portal"
    sed -i "s|^\( *\)custom_picker_binary = hyprland-preview-share-picker\$|\1$ours|" "$portal"
    ok "$(pretty "$portal") : l'écran choisi en présentation est partagé sans demander"
    todo "Écrans : le choix de l'écran à partager marche à partir de la prochaine connexion."
  fi
}
