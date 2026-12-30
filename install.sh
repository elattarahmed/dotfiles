#!/bin/bash
# Puts this machine's Omarchy customizations on another Omarchy machine.
# Run ./install.sh --help for the options, and see README.md.

set -euo pipefail

DOTFILES_DIR=$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)
source "$DOTFILES_DIR/lib/common.sh"

# id|on or off by default|menu label (commas are fine: the menu shows them as ‚)
ITEMS=(
  "hyde-themes|on|Thèmes de la galerie HyDE convertis pour Omarchy (commande hyde-theme)"
  "theme|off|Thème HyDE Obsidian Purple (Black_arch et Hermarchy installés aussi, à choisir dans le menu)"
  "browser-brave|off|Brave navigateur par défaut · les liens s'ouvrent dans le Brave déjà ouvert"
  "zsh|on|zsh par défaut · suggestions et coloration syntaxique"
  "zsh-p10k|on|zsh · prompt Powerlevel10k (son assistant fait choisir le style · sinon starship d'Omarchy)"
  "zsh-p10k-style|on|zsh · le style de prompt Powerlevel10k du dépôt tel quel (demande une police avec icônes Nerd Font)"
  "zsh-line-keys|on|zsh · Ctrl/Alt + Effacer/Suppr et Alt + flèches (début/fin de ligne)"
  "zsh-selection|on|zsh · sélection avec Maj + flèches · Alt+A/C/X tout sélectionner/copier/couper"
  "zsh-progress|on|zsh · cp, mv et rm avec deux barres de progression (totale et élément par élément)"
  "zsh-root|on|zsh et la même config pour root (sudo)"
  "ghostty|on|Ghostty comme terminal par défaut"
  "ghostty-font|on|Ghostty · texte en taille 11 au lieu de 9"
  "ghostty-tabs|on|Ghostty · Alt+T nouvel onglet · Alt+W fermer l'onglet"
  "resize-mode|off|Super+R puis flèches · redimensionner la fenêtre au clavier · indicateur RESIZE dans la barre"
  "scrolling-layout|on|Disposition en pages · une fenêtre par page · Super+Ctrl+F pleine page ↔ demi-page · Super+J deux fenêtres sur la même page ↔ une page chacune · Super+L pour changer un bureau"
  "vertical-workspaces|off|Orientation · coché : bureaux l'un au-dessus de l'autre et pages vers la droite · décoché : bureaux côte à côte et pages vers le bas · touches et gestes et animation suivent"
  "workspace-keys|off|Super+Ctrl+←/→ · bureau précédent/suivant · Super+Ctrl+↑/↓ · page précédente/suivante (inversé avec vertical-workspaces)"
  "macos-keys|off|Alt comme Cmd sur Mac · Alt+C/V/X · Alt+A/Z/S/F/T/W/L/R · Alt+1…9 · Super+Q · Ctrl+Alt+Espace émojis"
  "natural-scroll|off|Pavé tactile · défilement naturel (comme sur Mac) et plus lent"
  "touchscreen-off|on|Écran tactile désactivé"
  "caps-lock|on|Verr. Maj en vrai Verr. Maj (É È Ç À Ù) · Compose sur Ctrl droit"
  "gestures|on|Pavé tactile · 3 doigts ←/→ changent de bureau · 3 doigts ↑/↓ tournent les pages (inversé avec vertical-workspaces · ↑/↓ zoome juste après un tap)"
  "zoom|on|Zoom façon macOS · tap à 3 doigts puis glisser ↑/↓ (ou clic maintenu) · double clic à 3 doigts · remis à zéro pendant le verrouillage"
  "workspace-animation|on|Animation de glissement entre les bureaux (dans le sens où ils se suivent)"
  "rounded-corners|on|Coins légèrement arrondis (8 px) · fenêtres et aussi barre · menus · fenêtres du shell"
  "no-middle-paste|on|Pavé tactile · le clic/tap à 3 doigts ne colle jamais (même avec Maj/Ctrl/Alt) · il ne sert qu'au zoom"
  "plymouth|off|Écran de démarrage (mot de passe du disque) aux couleurs Matte Black"
  "sudo-notify|on|Notification quand sudo attend ton mot de passe ou ton empreinte · clic pour aller au terminal"
  "sudo-prompt|on|Fenêtre façon macOS quand sudo attend · empreinte puis mot de passe dans le terminal · ✓ autorisé (remplace la notification de sudo-notify)"
  "screensaver|on|Économiseur d'écran · ton texte en huit polices ASCII qui tournent (screensaver-text pour le changer)"
  "idle-lock|on|Veille · économiseur à 5 min · mot de passe dès qu'on revient · verrouillé et écran noir à 15 min"
  "session-restore|on|Session · à la connexion les fenêtres et applis rouvertes à leur place · onglets Ghostty avec leur dossier (et nvim…)"
  "clipboard|on|Historique du presse-papiers avec épingles (Alt+Maj+V) et bouton dans la barre"
  "screenshot-keys|on|Super+Maj+S · capture d'écran comme Impr écran (au lieu de Google Maps)"
  "emojis|on|Sélecteur d'émojis · l'émoji sélectionné entouré d'une bordure claire"
  "scale-button|on|Barre · taille de l'affichage (molette ou clic pour agrandir/réduire)"
  "sysstats|on|Barre · RAM / CPU / température (clic pour passer de l'un à l'autre)"
  "airpods|on|Barre · AirPods (batterie · réduction de bruit · détection d'oreille) avec le démon airpods-tui"
  "whichport|on|Barre · whichport et les serveurs de dev qui tournent (compilé depuis GitHub)"
  "bar-layout|on|Barre · transparente · langue avant l'horloge et icônes d'applis après le réseau"
  "control-center|on|Barre · Gestionnaire (Wi-Fi · Bluetooth · AirPods · VPN · luminosité · échelle · redimensionner) et groupe Applications toujours visible · remplace les icônes et le tiroir d'Omarchy"
  "bar-groups|on|Barre · un cadre léger autour de chaque groupe d'icônes (avec control-center, qui range la barre par groupes)"
  "privacy-indicator|on|Barre · point orange quand le micro enregistre · vert quand la caméra est utilisée (comme macOS)"
  "audio-visualizer|on|Barre · barres qui bougent avec la musique (cava) · seulement pendant la lecture"
  "pomodoro|on|Barre · minuteur Pomodoro seul (sans dashboard) 25/5 min · clic démarrer/pause · clic droit arrêter"
  "dashboard|on|Barre · horloge avec tableau de bord au survol · calendrier · météo · fuseaux · pomodoro · performances"
  "interstellar-bar|on|Barre et notifications aux couleurs Interstellar · VPN / IP locale / IP publique · titre de la fenêtre"
  "no-fcitx|on|Sans fcitx5 · Maj+flèches et touches mortes (^ ¨) fiables dans Ghostty"
  "ligatures|on|AltGr+O → œ au lieu de ø · AltGr+A → æ (avec Maj : Œ Æ)"
  "lockscreen-layout|on|Écran de verrouillage dans la même disposition clavier que la session (utile seulement avec fcitx5)"
  "lockscreen-info|on|Écran de verrouillage · grande heure et date · batterie · musique en cours (clone du verrouillage d'Omarchy · omarchy-shell lock preview pour le voir)"
  "apps|on|Applications en terminal · tree · glow (Markdown) · pacseek (recherche de paquets)"
  "neovim-spell|on|Neovim · correcteur orthographique français + anglais"
  "neovim-themes|on|Neovim · choisir son thème à part de celui d'Omarchy (<leader>uC ou :Theme)"
  "neovim-neotree|on|Neovim · explorateur de fichiers neo-tree (extra LazyVim)"
  "neovim-markdown|on|Neovim · fichiers .md mis en forme dans l'éditeur (titres · code · tableaux · cases à cocher) · seule la ligne en cours en texte brut · aperçu navigateur <leader>cp"
  "neovim-edit-style|on|Neovim · la ligne et le curseur colorés selon le mode (insertion · sélection…) · en Markdown la ligne brute en cours teintée"
  "neovim-insert-keys|on|Neovim · mode insertion · Ctrl+←/→ mot · Ctrl+↑/↓ paragraphe · Alt+←/→ début/fin de ligne · Alt+↑/↓ début/fin du fichier · Ctrl/Alt+Effacer/Suppr"
  "rust|off|Rust · rustup stable avec clippy/rustfmt/rust-analyzer · Rustlings · LazyVim Rust"
  "asm|off|Assembleur x86-64 · NASM, gdb + pwndbg, binutils, strace/ltrace (roadmap ESGI)"
  "git-ssh|off|Plusieurs comptes GitHub · une clé SSH et un alias github-<compte> chacun"
  "ssh-server|off|Serveur SSH · connexion depuis un autre ordinateur du réseau local seulement"
  "screens|on|Plusieurs écrans · Super+P (portable seul · externe seul · étendre · dupliquer) · disposition retenue pour chaque lieu · mode présentation · onglet Écrans du tableau de bord"
  "display-scale|on|Échelle de l'écran (demande la valeur)"
  "power-profile|on|Batterie · profil d'énergie équilibré (balanced) au lieu de performance"
  "builtin-mic|off|Framework 13 AMD · le vrai micro intégré par défaut (pas le micro fantôme · ni la prise jack vide · ni les AirPods) · enregistrement d'écran compris"
  "adaptive-refresh|off|Framework 13 AMD · Hz adaptatifs (VRR · 120 Hz quand ça bouge · ~40 Hz sinon) · Super+Ctrl+Alt+H affiche les Hz réels · paramètre noyau amdgpu (sudo + redémarrage)"
  "touchpad-reset|off|Pavé tactile · Super+Ctrl+Alt+P le réinitialise quand il croit qu'un doigt est resté posé · réinitialisé aussi après chaque veille (sudo)"
  "typing-guard|off|Pavé tactile · pendant la frappe et 0,8 s après · le curseur ne bouge plus et un effleurement (tap) ne clique plus · le clic appuyé passe toujours (Ctrl+clic · Maj+clic)"
)

# Modules in the order they run. Each one reads `selected <id>` for its items.
MODULES=(git-ssh theme browser zsh ghostty hyprland scrolling-layout power-profile adaptive-refresh touchpad-reset zoom-guard screensaver idle builtin-mic session plymouth sudo-notify sudo-prompt omarchy-plugins interstellar-bar airpods whichport input-method lockscreen-layout lockscreen-info neovim rust asm apps ssh-server display screens control-center guide)

# Modules that run even when only some items are asked for (cheap, and they
# keep the guide in step with the repo)
ALWAYS_MODULES=(guide)

SELECTION_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/selection"
# Every item that existed when the selection was saved: an item added to the
# repo since then and on by default joins the selection on the next run,
# while one the user turned off stays off.
KNOWN_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/known-items"
MODE_FILE="${XDG_CONFIG_HOME:-$HOME/.config}/dotfiles/mode"
TODOS=()
RELOGIN=()
# Items named on the command line (to install or to --disable): only the
# modules that handle them run. Empty: every module runs.
TARGETS=()
SELECTED=()
EXPLICIT=()

usage() {
  cat <<EOF
Usage: ./install.sh [options] [élément...]

Sans argument, un menu propose chaque élément (cochés : ceux déjà installés,
ou ceux par défaut la première fois).

  élément...        installe seulement ces éléments, en plus de ceux déjà
                    choisis : les autres ne sont pas réinstallés
  --disable élém... désactive ces éléments (seulement eux)
  --all             installe tout (l'orientation des bureaux reste comme elle est)
  --yes, -y         sans menu ni question (garde les choix enregistrés)
  --files-only      copie les fichiers seulement : pas de paquets, pas de sudo,
                    rien d'envoyé à la session en cours
  --link            met des liens vers le dépôt au lieu de copies : modifier
                    ces fichiers sur la machine modifie le dépôt (retenu)
  --copy            revient aux copies (retenu)
  --list            liste les éléments
  --help, -h        cette aide

Exemples :
  ./install.sh                     # menu
  ./install.sh --yes               # réinstalle les mêmes choix
  ./install.sh zoom                # ajoute le zoom
  ./install.sh --disable macos-keys
EOF
}

item_ids() {
  local item
  for item in "${ITEMS[@]}"; do echo "${item%%|*}"; done
}

# grep reads the whole list (no -q): with pipefail, grep -q quitting at the
# first match could fail the pipe when the writer had not finished yet.
is_item() { item_ids | grep -xF -- "$1" >/dev/null; }

selected() { printf '%s\n' "${SELECTED[@]}" | grep -xF -- "$1" >/dev/null; }
explicit() { printf '%s\n' "${EXPLICIT[@]}" | grep -xF -- "$1" >/dev/null; }

# module_handles MODULE ITEM: whether the module acts on that item, read from
# its code: `selected ITEM`/`explicit ITEM`, a "ITEM|..." entry (Hyprland
# features) or a name:ITEM pair (Ghostty's included files).
module_handles() {
  local file="$DOTFILES_DIR/modules/$1/module.sh" item=$2
  grep -v '^[[:space:]]*#' "$file" | grep -qE \
    "(selected|explicit) \"?$item\"?([^a-z0-9-]|\$)|\"$item\||:$item( |;|\$)"
}

# The modules to run: all of them, or only those handling the targets
modules_to_run() {
  local module item
  for module in "${MODULES[@]}"; do
    if ((!${#TARGETS[@]})) || printf '%s\n' "${ALWAYS_MODULES[@]}" | grep -qxF -- "$module"; then
      echo "$module"
      continue
    fi
    for item in "${TARGETS[@]}"; do
      if module_handles "$module" "$item"; then
        echo "$module"
        break
      fi
    done
  done
}

saved_selection() {
  local item id default
  if [[ -f $SELECTION_FILE ]]; then
    grep -v '^\s*\(#\|$\)' "$SELECTION_FILE" || true
    # A selection saved before known-items existed knows every current item
    [[ -f $KNOWN_FILE ]] || return 0
    for item in "${ITEMS[@]}"; do
      IFS='|' read -r id default _ <<<"$item"
      [[ $default == on ]] && ! grep -qxF -- "$id" "$KNOWN_FILE" && echo "$id"
    done
    return 0
  fi
  for item in "${ITEMS[@]}"; do
    IFS='|' read -r id default _ <<<"$item"
    [[ $default == on ]] && echo "$id"
  done
  # The last item may be off: don't let its failed test become the return
  # value, or `set -e` drops the items given on the command line
  return 0
}

menu() {
  local preselect=() labels=() item id label
  local saved
  saved=$(saved_selection)
  for item in "${ITEMS[@]}"; do
    IFS='|' read -r id _ label <<<"$item"
    # gum takes the pre-checked labels as one comma-separated list: a comma in
    # a label split it, and that item showed unchecked even when on. U+201A
    # (‚) looks the same and isn't a separator.
    label=${label//,/‚}
    labels+=("$label|$id")
    grep -xF -- "$id" <<<"$saved" >/dev/null && preselect+=("$label")
  done

  if command -v gum >/dev/null; then
    local joined
    joined=$(IFS=,; echo "${preselect[*]}")
    # gum 2 toggles with x or Tab; Space does nothing
    gum choose --no-limit --height 24 --label-delimiter="|" --selected="$joined" \
      --header "x (ou Tab) coche/décoche · Ctrl+A coche tout · Entrée valide" "${labels[@]}"
  else
    for item in "${ITEMS[@]}"; do
      IFS='|' read -r id _ label <<<"$item"
      local default=no
      grep -qxF -- "$id" <<<"$saved" && default=yes
      confirm "$label ?" "$default" && echo "$id"
    done
  fi
}

mode=install
args=()
all=0
link_choice=""
while (($#)); do
  case "$1" in
    --all) all=1 ;;
    --yes | -y) ASSUME_YES=1 ;;
    --files-only) FILES_ONLY=1 ;;
    --link) LINK=1; link_choice=link ;;
    --copy) LINK=0; link_choice=copy ;;
    --disable) mode=disable ;;
    --list)
      for item in "${ITEMS[@]}"; do
        IFS='|' read -r id default label <<<"$item"
        printf '%-20s %-4s %s\n' "$id" "$default" "$label"
      done
      exit 0
      ;;
    -h | --help) usage; exit 0 ;;
    -*) echo "Option inconnue : $1" >&2; usage >&2; exit 1 ;;
    *)
      is_item "$1" || { echo "Élément inconnu : $1 (voir ./install.sh --list)" >&2; exit 1; }
      args+=("$1")
      ;;
  esac
  shift
done

if ! command -v omarchy >/dev/null || ! command -v hyprctl >/dev/null; then
  warn "Omarchy n'a pas été trouvé : ces dotfiles sont faits pour Omarchy (Arch + Hyprland)."
  ((FILES_ONLY)) || confirm "Continuer quand même ?" no || exit 1
fi

# Links or copies: the last choice made with --link/--copy, copies otherwise
if [[ -z $link_choice && $(cat "$MODE_FILE" 2>/dev/null) == link ]]; then
  LINK=1
fi

if [[ $mode == disable ]]; then
  ((${#args[@]})) || { echo "--disable attend au moins un élément" >&2; exit 1; }
  TARGETS=("${args[@]}")
  mapfile -t SELECTED < <(saved_selection | grep -vxF -f <(printf '%s\n' "${args[@]}") || true)
elif ((${#args[@]})); then
  EXPLICIT=("${args[@]}")
  TARGETS=("${args[@]}")
  mapfile -t SELECTED < <({ saved_selection; printf '%s\n' "${args[@]}"; } | awk '!seen[$0]++')
elif ((all)); then
  # vertical-workspaces is a taste, not one more feature: kept as it was
  mapfile -t SELECTED < <(item_ids | grep -vxF vertical-workspaces; saved_selection | grep -xF vertical-workspaces || true)
elif interactive; then
  mapfile -t SELECTED < <(menu)
  ((${#SELECTED[@]})) || { echo "Rien de coché, rien à faire."; exit 0; }
else
  mapfile -t SELECTED < <(saved_selection)
fi

for module in "${MODULES[@]}"; do
  source "$DOTFILES_DIR/modules/$module/module.sh"
done
mapfile -t RUN_MODULES < <(modules_to_run)
if ((${#TARGETS[@]})); then
  info "Seulement : ${TARGETS[*]}"
  echo "  Modules lancés : ${RUN_MODULES[*]} (les autres éléments ne sont pas touchés)"
fi
for module in "${RUN_MODULES[@]}"; do
  "module_${module//-/_}"
done

# One restart of the shell for every plugin whose code changed (install_plugin)
if ((${RESTART_SHELL:-0})) && is_live; then
  # Omarchy refuses while the session is locked: say so rather than keep the old code
  if omarchy restart shell >/dev/null 2>&1; then
    ok "shell Omarchy redémarré (une fois, pour les plugins mis à jour)"
  else
    warn "shell Omarchy pas redémarré (session verrouillée ?) : les plugins mis à jour gardent l'ancien code"
    todo "Barre : lance omarchy restart shell pour charger les plugins mis à jour"
  fi
fi

mkdir -p "$(dirname "$SELECTION_FILE")"
[[ -n $link_choice ]] && echo "$link_choice" >"$MODE_FILE"
{
  echo "# Éléments installés par $(pretty "$DOTFILES_DIR")/install.sh (un par ligne)"
  printf '%s\n' "${SELECTED[@]}"
} >"$SELECTION_FILE"
item_ids >"$KNOWN_FILE"

if is_live && command -v hyprctl >/dev/null && [[ -n ${HYPRLAND_INSTANCE_SIGNATURE:-} ]]; then
  hyprctl reload >/dev/null
  sleep 1
  errors=$(hyprctl configerrors 2>/dev/null | grep -v '^\s*$' || true)
  [[ -z $errors ]] || warn "Hyprland signale des erreurs de config :"$'\n'"$errors"
fi

info "Terminé"
if [[ -d $BACKUP_DIR ]]; then
  echo "  Anciennes versions des fichiers remplacés : $(pretty "$BACKUP_DIR")"
fi
if ((${#RELOGIN[@]})); then
  echo
  printf '\033[1;33m┃ DÉCONNECTE-TOI PUIS RECONNECTE-TOI\033[0m (Super+Échap → Logout) pour que :\n'
  printf '\033[1;33m┃\033[0m   • %s\n' "${RELOGIN[@]}" | awk '!seen[$0]++'
fi
if ((${#TODOS[@]})); then
  echo
  echo "À faire de ton côté :"
  printf '  • %s\n' "${TODOS[@]}"
fi

# How to change what was just installed; the details are in dotfiles-guide.
# Only after a full run: a targeted one shouldn't bury its result under them.
((${#TARGETS[@]})) && exit 0
TIPS=()
selected neovim-themes && TIPS+=("Thème de Neovim : <leader>uC ou :Theme (aperçu, Entrée pour garder) · :Theme omarchy pour suivre Omarchy")
selected git-ssh && TIPS+=("Cloner avec un compte : git clone git@github-<alias>:<owner>/<repo>.git (le repo garde ce compte) · ./install.sh git-ssh pour en ajouter un")
TIPS+=("Fond d'écran : Super+Ctrl+Espace · omarchy theme bg set <image>")
selected hyde-themes && TIPS+=("Thèmes et fonds HyDE : hyde-theme preview (aperçu dans le navigateur), puis hyde-theme install \"<Nom>\" --set")
TIPS+=("Écran de déverrouillage du disque : menu Super+Espace → Appearance → Unlock · omarchy plymouth list")
if selected screensaver; then
  TIPS+=("Économiseur : omarchy launch screensaver force pour le voir · screensaver-text set \"Texte\" pour le changer")
else
  TIPS+=("Économiseur : omarchy launch screensaver force pour le voir · Super+Espace → Appearance → Branding → Screensaver")
fi
echo
echo "Pour personnaliser (tutoriel complet : dotfiles-guide, ou dotfiles-guide <sujet>) :"
printf '  • %s\n' "${TIPS[@]}"
