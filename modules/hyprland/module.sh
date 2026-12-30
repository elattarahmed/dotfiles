# Hyprland features: each one is a file in ~/.config/hypr/dotfiles/, turned
# on or off in ~/.config/hypr/dotfiles.lua, which hyprland.lua requires.

# item|feature file|comment in dotfiles.lua
HYPR_FEATURES=(
  "workspace-keys|workspace_keys|SUPER + CTRL + LEFT/RIGHT: previous/next workspace, UP/DOWN: previous/next page (swapped with vertical workspaces)"
  "resize-mode|resize_mode|SUPER + R, then arrows: resize the active window"
  "macos-keys|macos_keys|ALT as Cmd: Alt+C/V/X, Alt+A/Z/S/F/T/W/L/R, Alt+1..9, SUPER + Q, CTRL + ALT + SPACE emojis"
  "clipboard|clipboard_keys|ALT + SHIFT + V: clipboard history with pins"
  "screenshot-keys|screenshot_keys|SUPER + SHIFT + S: screenshot (instead of Google Maps)"
  "scrolling-layout|scrolling_columns|Scrolling layout: a page per window; SUPER + CTRL + F full page <-> half page"
  "zoom|zoom|3-finger tap then swipe up/down, or click held and drag: zoom like macOS"
  "gestures|gestures|3-finger swipe left/right: switch workspace, up/down: turn the pages (swapped with vertical workspaces; up/down zooms right after a 3-finger tap)"
  "natural-scroll|natural_scroll|Touchpad: natural (macOS) scrolling, slower"
  "touchscreen-off|touchscreen_off|Touchscreen turned off"
  "adaptive-refresh|adaptive_refresh|VRR on the built-in screen, SUPER + CTRL + ALT + H: live refresh rate"
  "touchpad-reset|touchpad_reset|SUPER + CTRL + ALT + P: reset a touchpad stuck with ghost fingers"
  "dashboard|touchpad_on|SUPER + CTRL + ALT + I: turn the touchpad back on (the dashboard can turn it off)"
  "typing-guard|typing_guard|Cursor still and taps off while typing, until 0.8 s after the last key; modifiers end it"
  "caps-lock|caps_lock|Real Caps Lock, Compose on Right Ctrl"
  "ligatures|ligatures|AltGr+O types œ (AltGr+Shift+O: Œ) instead of ø"
  "workspace-animation|workspace_animation|Slide between workspaces"
  "rounded-corners|rounded_corners|Slightly rounded corners (8 px), followed by the Omarchy shell"
  "no-middle-paste|no_middle_paste|3-finger click/tap never pastes, whatever keys are held"
  "screens|screens|SUPER + P: what the screens show; each set of screens takes back its arrangement when plugged in"
  "whichport|whichport_window|whichport opens as a floating window"
  "screensaver|screensaver_workspace|Screensaver on a normal workspace: Omarchy's special one made Hyprland redraw the desktop under it every frame"
)

detect_touchscreen() {
  if is_live && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    hyprctl devices -j | jq -r '.touch[0].name // empty'
  elif [[ -f $HOME/.config/hypr/dotfiles.lua ]]; then
    sed -n 's/^ *touchscreen = "\(.*\)",.*/\1/p' "$HOME/.config/hypr/dotfiles.lua"
  fi
}

detect_touchpad() {
  if is_live && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
    hyprctl devices -j | jq -r '[.mice[].name | select(test("touchpad"; "i"))][0] // empty'
  elif [[ -f $HOME/.config/hypr/dotfiles.lua ]]; then
    sed -n 's/^ *touchpad = "\(.*\)",.*/\1/p' "$HOME/.config/hypr/dotfiles.lua"
  fi
}

module_hyprland() {
  local dir="$DOTFILES_DIR/modules/hyprland"
  local hypr="$HOME/.config/hypr"
  info "Hyprland"

  # The same customizations written straight into Omarchy's files would run twice
  local found
  # Commented-out lines don't count: Omarchy's own files carry examples
  local file pattern='\(macOS style\)|require\("hypr\.zoom"\)|middle_click_paste|org\.omarchy\.whichport|leaf = "workspaces", enabled = true|"SUPER \+ CTRL \+ LEFT", "Previous workspace"|natural_scroll = true|touchscreen_enabled|compose:rctrl|"CTRL \+ ALT \+ SPACE"|"Resize mode"|org\.omarchy\.hz|"hz --toggle"|"Reset touchpad"'
  found=$(for file in "$hypr"/{bindings,input,looknfeel,hyprland}.lua; do
    [[ -f $file ]] && grep -v '^\s*--' "$file" | grep -qE "$pattern" && echo "$file"
  done || true)
  if [[ -n $found ]]; then
    warn "ces fichiers contiennent déjà ces réglages : les installer aussi les doublerait (un Alt+V qui colle deux fois…)"
    printf '      %s\n' $found | sed "s|$HOME|~|" >&2
    warn "fonctionnalités Hyprland non installées"
    todo "Hyprland : retire d'abord ces réglages de ~/.config/hypr (README, « Migrer une machine déjà configurée »), puis relance ./install.sh."
    return 0
  fi

  local file
  for file in "$dir"/features/*.lua; do
    install_file "$file" "$hypr/dotfiles/$(basename "$file")"
  done

  local touchpad
  touchpad=$(detect_touchpad)
  if selected zoom && [[ -z $touchpad ]]; then
    warn "aucun pavé tactile trouvé : le zoom reste inactif (réglage touchpad dans $(pretty "$hypr/dotfiles.lua"))"
  fi

  local touchscreen
  touchscreen=$(detect_touchscreen)

  local workspaces=horizontal
  selected vertical-workspaces && workspaces=vertical

  local entry item feature comment lines=""
  for entry in "${HYPR_FEATURES[@]}"; do
    IFS='|' read -r item feature comment <<<"$entry"
    local state=false
    selected "$item" && state=true
    lines+=$(printf '  { %-24s %-6s -- %s' "\"$feature\"," "$state }," "$comment")$'\n'
  done

  write_file "$hypr/dotfiles.lua" <<EOF
-- Hyprland features from the dotfiles repo, one file each in hypr/dotfiles/.
-- Set one to false and run \`hyprctl reload\` to turn it off. ./install.sh
-- rewrites this file from its saved choices, so to keep a change, use
-- ./install.sh --disable <item> (or ./install.sh <item> to turn one on).
local features = {
${lines}}

local settings = {
  touchpad = "${touchpad}", -- for zoom and typing_guard, from \`hyprctl devices\`
  touchscreen = "${touchscreen}", -- for touchscreen_off, from \`hyprctl devices\`
  -- "horizontal": workspaces side by side, pages stacked downwards
  -- "vertical": workspaces one above the other, pages going right
  -- (item vertical-workspaces; keys, gestures and animation follow)
  workspaces = "${workspaces}",
}

for _, feature in ipairs(features) do
  local module = "hypr.dotfiles." .. feature[1]
  if feature[2] and package.searchpath(module, package.path) then
    require(module)(settings)
  end
end
EOF

  local main="$hypr/hyprland.lua"
  if [[ -f $main ]] && ! grep -q '^require("hypr.dotfiles")' "$main"; then
    backup "$main"
    if grep -q '^require("hypr.autostart")' "$main"; then
      sed -i 's/^require("hypr.autostart")$/&\nrequire("hypr.dotfiles")/' "$main"
    else
      printf '\n-- Features from the dotfiles repo (see hypr/dotfiles.lua)\nrequire("hypr.dotfiles")\n' >>"$main"
    fi
    ok "$(pretty "$main") charge maintenant hypr/dotfiles.lua"
  fi
}
