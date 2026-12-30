# dotfiles

Ma configuration [Omarchy](https://omarchy.org/) (Arch Linux + Hyprland), prête à poser sur n'importe quelle machine Omarchy avec **un seul script**. Chaque fonctionnalité s'active ou se désactive séparément, depuis un menu.

**En bref, ce que ça apporte :**

- ⌨️ **Les réflexes du Mac** : Alt fait office de Cmd (Alt+C/V, Alt+←/→…), le zoom à trois doigts, le défilement naturel.
- 🐚 **Un terminal confortable** : zsh avec suggestions, sélection au clavier comme dans un éditeur, barres de progression pour `cp`, `mv` et `rm`, Ghostty avec onglets.
- 🧭 **Une barre enrichie** : centre de contrôle (Wi-Fi, Bluetooth, AirPods, son, luminosité), tableau de bord avec calendrier et météo, historique du presse-papiers, Pomodoro, indicateur micro/caméra.
- 🔒 **Veille et session** : économiseur personnalisé, mot de passe au retour, écran noir à 15 min, et **tes fenêtres rouvertes à leur place** au démarrage suivant.
- 🛠️ **Le développement** : plusieurs comptes GitHub sans se tromper d'identité, Rust, assembleur, Neovim en français et anglais.

> ⌨️ **Toutes les commandes ajoutées** (`hyde-theme`, `screensaver-text`, `dotfiles-session`…) : [Les commandes](#les-commandes).
>
> 📖 **Tutoriel pas à pas** (thèmes, fond d'écran, comptes GitHub, économiseur, écran de démarrage…) : [GUIDE.md](GUIDE.md), ou la commande `dotfiles-guide` une fois installé.

---

## Installation

Sur une machine où **Omarchy est déjà installé** :

```bash
git clone https://github.com/elattarahmed/dotfiles
cd dotfiles
./install.sh
```

1. **Un menu s'ouvre** avec toutes les fonctionnalités ; celles recommandées sont déjà cochées.
   **x** (ou **Tab**) coche ou décoche, **Ctrl+A** coche tout, **Entrée** valide, **Échap** quitte sans rien installer. La barre d'espace ne fait rien.
2. **Le script installe** ce que tu as coché. Il demande ton mot de passe sudo quand il en a besoin (paquets, réglages système), et pose quelques questions selon les choix : texte de l'économiseur, comptes GitHub…
3. **À la fin**, il récapitule ce qui reste à faire de ton côté (par exemple se déconnecter une fois, ou coller une clé SSH sur GitHub) et comment personnaliser le reste.

Rien n'est perdu : chaque fichier remplacé est d'abord sauvegardé dans `~/.local/state/dotfiles/backups/<date>/`. Relancer le script ne refait que ce qui a changé.

---

## Les fonctionnalités

✓ = coché par défaut dans le menu. Le nom entre `accents graves` est celui à utiliser avec `./install.sh` (voir [Choisir ses éléments](#choisir-ses-éléments)).

### 🐚 Le terminal : zsh et Ghostty

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `zsh` | ✓ | zsh devient ton shell. Les **suggestions grisées** viennent de ton historique : **→** pour les accepter. Coloration des commandes, alias et fonctions d'Omarchy. |
| `zsh-p10k` | ✓ | Le prompt **Powerlevel10k**. Au premier lancement, un assistant te fait choisir son style ; `p10k configure` pour le refaire. Décoché : le prompt d'origine d'Omarchy. |
| `zsh-p10k-style` | ✓ | Reprend tel quel le style de prompt du dépôt, sans passer par l'assistant. Il faut une police avec icônes (Nerd Font). |
| `zsh-line-keys` | ✓ | **Ctrl+Effacer** efface un mot, **Alt+Effacer** toute la ligne avant le curseur, **Alt+←/→** saute en début/fin de ligne. |
| `zsh-selection` | ✓ | **Sélectionne au clavier** comme dans un éditeur : **Maj+flèches**. Taper remplace la sélection. **Alt+A** tout sélectionner, **Alt+C** copier, **Alt+X** couper. |
| `zsh-progress` | ✓ | `cp`, `mv` et `rm` affichent **deux barres de progression** : le total et l'élément en cours. |
| `zsh-root` | ✓ | La même config pour root (`sudo -i`). |
| `ghostty` | ✓ | **Ghostty** devient le terminal par défaut. |
| `ghostty-font` | ✓ | Texte en taille 11 au lieu de 9. **Ctrl+=** / **Ctrl+-** / **Ctrl+0** changent la taille d'une fenêtre. |
| `ghostty-tabs` | ✓ | **Alt+T** ouvre un onglet, **Alt+W** le ferme. |

<details>
<summary>Comment ça marche</summary>

- Les barres de `cp` et `mv` viennent d'[advcpmv](https://github.com/jarun/advcpmv) (AUR). Celles de `rm` viennent d'`advrm`, un outil du dépôt installé dans `/usr/local/bin` (avec sudo) pour que `sudo rm` le trouve aussi. Pour `-i`, `-I`, `-v` et les fichiers protégés en écriture, c'est le vrai `rm` qui travaille : ses questions de sécurité restent les mêmes.
- Tout ça ne s'applique qu'au terminal : les scripts gardent les commandes normales.
- Tes ajouts personnels vont dans `~/.zshrc.local`, que le script ne touche jamais.
</details>

### ⌨️ Clavier et raccourcis

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `macos-keys` | | **Alt fait office de Cmd** du Mac : Alt+C/V/X, Alt+Z, Alt+T/W, Alt+←/→… (liste complète dans l'[aide-mémoire](#aide-mémoire-des-raccourcis)). Dans un terminal, les touches Alt passent telles quelles et Ctrl+C arrête toujours la commande. |
| `workspace-keys` | | **Super+Ctrl+←/→** : bureau précédent / suivant (après le dernier, un bureau vide). **Super+Ctrl+↑/↓** : page précédente / suivante du bureau. |
| `resize-mode` | | **Super+R**, puis les flèches redimensionnent la fenêtre (Maj = plus vite), **Échap** pour finir. « RESIZE » s'allume dans la barre pendant ce temps. |
| `caps-lock` | ✓ | **Verr. Maj** tape enfin les majuscules accentuées (É, È, Ç, À, Ù). La touche **Compose** est sur **Ctrl droit**. |
| `ligatures` | ✓ | **AltGr+O → œ**, **AltGr+A → æ** (avec Maj : Œ, Æ). |
| `no-fcitx` | ✓ | Retire fcitx5, qui faisait écrire « C » ou « D » au lieu de sélectionner avec Maj+flèches dans Ghostty. Les accents (^ ¨) marchent normalement. |
| `screenshot-keys` | ✓ | **Super+Maj+S** fait une capture d'écran, comme Impr écran. |
| `emojis` | ✓ | Sélecteur d'émojis : **Ctrl+Alt+Espace** (comme Ctrl+Cmd+Espace sur Mac) ou Super+Ctrl+E. |

<details>
<summary>Comment ça marche</summary>

- `macos-keys` reconnaît les terminaux et les consoles distantes. Dans Ghostty, Alt+C copie la sélection et laisse zsh gérer le reste. Dans la console xterm.js de **Proxmox**, Alt+C/V copient et collent avec ton PC, et Alt+flèches vont en début/fin de ligne, que la VM tourne sous bash ou zsh. Dans noVNC, les visionneuses de VM et les bureaux à distance, les touches Alt passent telles quelles : Alt+C ne devient jamais un Ctrl+C qui couperait un programme dans la VM.
- `ligatures` est une option de disposition clavier (`dotfiles:oe`, dans `~/.config/xkb`). Hyprland ne la voit qu'à son démarrage : **déconnecte-toi une fois** après l'installation. ø reste possible avec Compose, puis /, puis o.
</details>

### 🖐️ Pavé tactile et écran

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `scrolling-layout` | ✓ | Disposition **en pages** : chaque nouvelle fenêtre prend **une page entière, sous les autres** (3 doigts ↑/↓ ou Super+Ctrl+↑/↓ pour passer de l'une à l'autre), et les bureaux sont **côte à côte** (ou l'inverse : `vertical-workspaces`). **Super+Ctrl+F** passe la fenêtre en demi-page, et inversement. **Super+J** met deux fenêtres **sur une même page**, ou les remet une par page. En mosaïque, ces deux raccourcis gardent leur rôle d'Omarchy. Les bureaux qui ont déjà des fenêtres gardent leur disposition : **Super+L** fait passer un bureau en mosaïque, flottant ou pages. |
| `vertical-workspaces` | | **L'orientation, au choix.** Décoché : bureaux **côte à côte**, nouvelles pages **vers le bas**. Coché : bureaux **l'un au-dessus de l'autre**, nouvelles pages **vers la droite**. Les touches, les gestes et l'animation suivent : [comment choisir](#lorientation-des-bureaux). |
| `gestures` | ✓ | **3 doigts ←/→** changent de bureau, **3 doigts ↑/↓** tournent les pages du bureau (juste après un tap à 3 doigts, ils zooment). Bureaux et pages **suivent les doigts** : lâché avant la moitié, tout revient en place. |
| `zoom` | ✓ | **Zoom façon Mac** : **tap (ou clic) à 3 doigts, puis glisser à 3 doigts ↑/↓** dans les 2 secondes, ou **clic à 3 doigts maintenu** puis glisser. **Double clic à 3 doigts** : vue normale ↔ dernier zoom. Le zoom revient à la normale pendant le verrouillage, puis se remet. |
| `no-middle-paste` | ✓ | Le clic ou le tap à 3 doigts **ne colle jamais** de texte par accident ; il ne sert qu'au zoom. Le bouton du milieu d'une vraie souris garde son rôle. |
| `natural-scroll` | | **Défilement naturel**, comme sur Mac (le contenu suit les doigts), et plus lent. |
| `typing-guard` | | **Pendant que tu tapes** (et 0,8 s après), le pointeur ne bouge plus et un effleurement ne clique plus : ta paume ne déplace plus le curseur au milieu d'une phrase. Un vrai clic appuyé passe toujours. |
| `touchpad-reset` | | Le pavé croit qu'un doigt est resté posé (bouger fait défiler…) ? **Super+Ctrl+Alt+P** le remet d'aplomb. C'est aussi fait automatiquement après chaque veille. |
| `touchscreen-off` | ✓ | Désactive l'écran tactile. |
| `display-scale` | ✓ | Demande l'échelle de l'écran (125 %…) à l'installation. |
| `screens` | ✓ | **Plusieurs écrans.** **Super+P** : portable seul, externe seul, étendre ou dupliquer. Dans l'onglet **Écrans** du tableau de bord, **glisse chaque écran là où il se trouve** : la souris passe de l'un à l'autre dans ce sens. La disposition est retenue pour chaque combinaison d'écrans (maison, bureau…) et revient au branchement. Et un **mode présentation** : ni notifications, ni veille, ni verrouillage. |
| `rounded-corners` | ✓ | Coins légèrement arrondis (8 px) partout : fenêtres, barre, menus, verrouillage. |
| `workspace-animation` | ✓ | Les bureaux glissent dans le sens où ils se suivent : de côté, ou de haut en bas avec `vertical-workspaces`. |

<details>
<summary>Comment ça marche</summary>

- `no-middle-paste` capte le clic du milieu du pavé quelles que soient les touches tenues, et Ghostty ignore en plus le clic du milieu.
- `typing-guard` ne coupe jamais le pavé : il met son accélération à zéro et désactive le tap le temps de la frappe. Ctrl, Maj, Alt, AltGr et Super ne déclenchent rien et rendent la main tout de suite. Délai : `GUARD_MS` dans `~/.config/hypr/dotfiles/typing_guard.lua`.
- `touchpad-reset` détache puis rattache le pilote du pavé par un script root fixe (`/usr/local/lib/dotfiles/touchpad-rebind`), qu'une règle sudoers te laisse lancer sans mot de passe.
- `screens` reconnaît un écran à sa marque, son modèle et son numéro de série, pas à la prise. « Portable seul » ne dure que jusqu'à la fin de la session, pour ne pas retrouver un écran noir au démarrage. En présentation, si tu as choisi un écran à partager dans le tableau de bord, **toute appli qui demande à partager l'écran reçoit celui-là sans te poser la question** ; laisse « Demander » pour garder le choix à chaque fois (réglage lu par le portail à la connexion, dans `~/.config/hypr/xdph.conf`).
- Arrondi des coins : `ROUNDING` dans `~/.config/hypr/dotfiles/rounded_corners.lua`.
</details>

### 🧭 La barre

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `control-center` | ✓ | **Centre de contrôle** façon macOS, à côté de la batterie : Wi-Fi, Bluetooth, AirPods, VPN, son, micro, luminosité, échelle. Survole ou clique l'icône. Les icônes de tes applis (Discord, VLC…) restent toujours visibles. |
| `dashboard` | ✓ | **Survole l'horloge** : calendrier, météo, fuseaux horaires, Pomodoro, raccourcis (ne pas déranger, veilleuse, capture, **lecture de QR code détaillée**…), écrans (`screens`) et performances de la machine. Clique pour le garder ouvert. |
| `pomodoro` | ✓ | Minuteur **25 min / 5 min** : clic pour démarrer ou mettre en pause, clic droit pour arrêter, molette pour la durée. Une notification t'annonce les pauses. |
| `clipboard` | ✓ | **Historique du presse-papiers** avec épingles : **Alt+Maj+V**. Aussi pour la sortie d'une commande : `ls \| wl-copy`. |
| `sysstats` | ✓ | RAM, processeur ou température ; un clic passe de l'un à l'autre. |
| `scale-button` | ✓ | Taille de l'affichage : molette ou clic pour agrandir ou réduire. |
| `airpods` | ✓ | **Batterie** de chaque écouteur et du boîtier, **réduction de bruit**, détection d'oreille. |
| `privacy-indicator` | ✓ | Un **point orange** quand une appli utilise le micro, **vert** pour la caméra, comme sur macOS. Survole-le pour savoir laquelle. |
| `audio-visualizer` | ✓ | Des barres qui **bougent avec la musique**. Survole-les pour voir le morceau, la pochette et les commandes de lecture. |
| `whichport` | ✓ | Les **serveurs de dev** qui tournent et leurs ports. |
| `bar-groups` | ✓ | Un cadre léger autour de chaque groupe d'icônes. |
| `bar-layout` | ✓ | Barre transparente, langue du clavier avant l'horloge, icônes d'applis après le réseau. |
| `interstellar-bar` | ✓ | Les couleurs **Interstellar** pour la barre et les notifications, le titre de la fenêtre active, le VPN et ton IP (clic : copier l'IP publique, clic droit : l'IP locale). |

<details>
<summary>Comment ça marche</summary>

- `control-center` remplace les icônes réseau, Bluetooth, écran, VPN, AirPods et le tiroir d'Omarchy (Super+Ctrl+N / B / D n'ouvrent donc plus de panneau). Il gère tout lui-même : connexion Wi-Fi avec mot de passe sur place, appairage Bluetooth, modes des AirPods. Pour **oublier un appareil Bluetooth** (après avoir réinitialisé des AirPods, par exemple), survole-le et clique deux fois sur 󰅙.
- `dashboard` ne relève ses données que quand il est ouvert. Villes, ville de la météo (wttr.in), format de l'heure et durées du Pomodoro : `cities`, `location`, `format`, `work`… dans `~/.config/omarchy/shell.json`. **Super+Ctrl+Alt+I** réactive le pavé tactile s'il a été coupé depuis ses raccourcis.
- `clipboard` est une copie améliorée du gestionnaire d'Omarchy. Désactiver l'élément perd les épingles, mais le script sauvegarde l'historique avant.
- `airpods` installe le démon `airpods-tui-bin` (AUR) et ajoute l'identifiant Apple au Bluetooth (sudo). Il faut **réappairer les AirPods une fois** après l'installation. Le plugin ([omarchy-airpods](https://github.com/SotoAugusto/omarchy-airpods)) se met à jour avec `omarchy plugin update`.
- `privacy-indicator` lit les flux d'enregistrement de PipeWire et le pilote de la caméra ; rien n'apparaît le reste du temps.
- `audio-visualizer` utilise `cava`, qui ne tourne que pendant la lecture.
- `interstellar-bar` interroge api.ipify.org et ipapi.co toutes les 5 min, ou dès que le réseau change. La barre devient opaque.
- [whichport](https://github.com/elattarahmed/whichport) est compilé depuis GitHub.
</details>

### 🔒 Veille, verrouillage et session

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `idle-lock` | ✓ | Sans activité : **économiseur à 5 min**, puis **mot de passe** dès que tu reviens ; à **15 min**, verrouillage et **écran noir**. |
| `screensaver` | ✓ | L'économiseur affiche **ton texte** en grandes lettres ASCII, dans huit styles qui tournent. Change-le avec `screensaver-text set "Ton texte"`. |
| `session-restore` | ✓ | Au démarrage suivant, **tes fenêtres reviennent** sur leur bureau et à leur place, et tes onglets Ghostty dans leur dossier (avec `nvim`, `lazygit`… relancés). `dotfiles-session show` pour voir ce qui sera rouvert. Avec **plusieurs écrans**, chaque fenêtre retrouve le sien ; s'il n'est pas branché, ses bureaux se placent après le dernier bureau pris (1, 3, 4, 5 → 6) et repartent chez lui au branchement. |
| `lockscreen-info` | ✓ | Écran de verrouillage avec **grande heure**, date, batterie et **musique en cours**. Aperçu sans verrouiller : `omarchy-shell lock preview`. |
| `lockscreen-layout` | ✓ | Le mot de passe du verrouillage se tape dans la même disposition clavier que la session (utile seulement avec fcitx5). |
| `sudo-prompt` | ✓ | Quand `sudo` attend, une **petite fenêtre** t'indique quoi faire : toucher le capteur d'empreinte, ou taper ton mot de passe dans le terminal. Un clic dessus te ramène au terminal. |
| `sudo-notify` | ✓ | Une **notification** quand `sudo` attend (remplacée par la fenêtre de `sudo-prompt` si les deux sont cochés). |
| `plymouth` | | L'**écran de démarrage**, celui du mot de passe du disque, aux couleurs Matte Black. |
| `power-profile` | ✓ | Profil d'énergie **équilibré** plutôt que « performance », pour la batterie. |

<details>
<summary>Comment ça marche</summary>

- **Veille :** Omarchy ferme l'économiseur quand il verrouille, et rien ne peut s'afficher par-dessus l'écran de verrouillage. Le service `screensaver-lock` verrouille donc dès que l'économiseur se ferme. Un économiseur lancé à la main (menu System → Screensaver) ne verrouille pas. Délais : `IDLE_SCREENSAVER` et `IDLE_BLANK` dans `modules/idle/module.sh`.
- **Économiseur :** il s'affiche sur le bureau 90 et non sur le bureau spécial d'Omarchy, sous lequel Hyprland redessinait tout le bureau à chaque image (carte graphique ~65 % → ~25 %, ventilateurs calmes). Tes réglages (texte, polices) sont dans `~/.config/dotfiles/screensaver.conf`, jamais dans le dépôt. Voir [plus bas](#léconomiseur-décran) pour toutes les commandes.
- **Session :** le service `dotfiles-session` garde un instantané à jour pendant que tu travailles et le gèle dès que la session se termine (Omarchy ferme toutes les fenêtres avant d'éteindre). Après une coupure de courant, c'est le dernier instantané qui revient. `dotfiles-session clear` saute la prochaine réouverture. Les VM QEMU ne sont pas rouvertes. Détails : guide, partie 8.
- **sudo-prompt / sudo-notify** ajoutent des lignes `optional` dans `/etc/pam.d/sudo`, qui lancent un script root copié dans `/usr/local/lib/dotfiles`. Elles ne peuvent pas faire échouer sudo.
- **lockscreen-info** est un clone du verrouillage d'Omarchy : seul l'affichage change, le mot de passe et l'empreinte restent les siens. Relance `./install.sh lockscreen-info` après une mise à jour d'Omarchy.
</details>

### 🎨 Apparence et navigateur

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `hyde-themes` | ✓ | La commande `hyde-theme` transforme les **70 thèmes de la [galerie HyDE](https://github.com/HyDE-Project/hyde-gallery)** en thèmes Omarchy, fonds d'écran compris : `hyde-theme preview` pour les voir, `hyde-theme install "Bad Blood" --set` pour en appliquer un. |
| `theme` | | Le thème **Obsidian Purple** (HyDE). Black_arch et Hermarchy sont installés aussi : choisis avec **Super+Ctrl+T**. |
| `browser-brave` | | **Brave** devient le navigateur par défaut ; les liens s'ouvrent dans le Brave déjà ouvert. |

<details>
<summary>Comment ça marche</summary>

- `hyde-theme` télécharge seulement le dossier du thème. Sa palette devient le `colors.toml` d'Omarchy, qui en déduit le terminal, la barre, Neovim… Les thèmes s'appellent `hyde-…` pour ne pas remplacer ceux d'Omarchy. Ceux listés dans `HYDE_THEMES` (`modules/theme/module.sh`) s'installent avec le dépôt.
- Thème appliqué par défaut : `THEME_NAME` dans `modules/theme/module.sh`.
- Fond d'écran : **Super+Ctrl+Espace**. Tout est expliqué dans le guide, partie 4.
</details>

### ✍️ Neovim et applications

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `neovim-themes` | ✓ | Un **thème Neovim à part** de celui d'Omarchy : `<leader>uC` ou `:Theme` (aperçu en direct, Entrée pour garder), `:Theme omarchy` pour revenir. |
| `neovim-spell` | ✓ | **Correcteur orthographique** français et anglais. |
| `neovim-neotree` | ✓ | **Explorateur de fichiers** neo-tree. |
| `neovim-edit-style` | ✓ | **Ce que tu édites ressort** : la ligne du curseur, son numéro et le curseur prennent une couleur selon le mode (insertion en cyan, sélection en violet, suppression en rouge…). En Markdown, la ligne restée en texte brut est teintée de la couleur des titres. Les couleurs suivent le thème et restent visibles malgré le fond transparent d'Omarchy. |
| `neovim-insert-keys` | ✓ | En mode insertion, les flèches avec Ctrl/Alt se déplacent et effacent **comme dans un navigateur** (mêmes touches que zsh). |
| `neovim-markdown` | ✓ | Les fichiers **`.md` mis en forme dans Neovim** : titres en bandeau avec icône, blocs de code encadrés, tableaux, puces, cases à cocher et citations dessinés. Seule la ligne en cours repasse en texte brut, même pendant que tu écris : elle se distingue du reste, mis en forme. **`<leader>um`** coupe ou remet le rendu, **`<leader>cp`** ouvre l'aperçu dans le navigateur. |
| `apps` | ✓ | `tree` (arborescence d'un dossier), `glow` (lire du Markdown joliment), `pacseek` (chercher et installer des paquets). |

### 🛠️ Développement et réseau

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `git-ssh` | | **Plusieurs comptes GitHub** sur la même machine, chacun avec sa clé SSH. Un repo cloné avec un compte garde **toujours** la bonne identité pour ses commits. Voir [plus bas](#plusieurs-comptes-github). |
| `rust` | | **Rust** (avec clippy, rustfmt, rust-analyzer), les exercices **Rustlings** et Rust dans Neovim. |
| `asm` | | **Assembleur x86-64** : NASM, gdb avec pwndbg, objdump, strace, ltrace. |
| `ssh-server` | | **Serveur SSH**, accessible seulement depuis ton réseau local. |

### 💻 Spécifique au Framework Laptop 13 AMD

| Élément | ✓ | Ce que ça fait, comment s'en servir |
|---|:-:|---|
| `builtin-mic` | | Le **vrai micro intégré** devient le micro par défaut. L'enregistrement d'écran l'utilise, et le switch de confidentialité le coupe vraiment. |
| `adaptive-refresh` | | **Hz adaptatifs** : 120 Hz quand ça bouge, ~40 Hz sinon, pour la batterie. **Super+Ctrl+Alt+H** affiche les Hz réels. Demande un redémarrage. |

<details>
<summary>Comment ça marche</summary>

- `builtin-mic` : le « Digital Microphone » que propose le système est une carte fantôme du firmware, qui n'enregistre qu'un signal plat. La règle coupe l'UCM pour la carte Realtek ALC285, dont l'entrée analogique est le vrai micro, et la place devant la prise jack et les AirPods. Le volume reste à 30 %, puisque le micro sature au-dessus de 45 %. Installé seulement sur ce modèle.
- `adaptive-refresh` passe le curseur en logiciel (sinon il rame avec le VRR) et ajoute le paramètre noyau `amdgpu.dcdebugmask=0x610`, sans lequel l'écran peut figer. Voir `dotfiles-guide framework`.
</details>

### 📖 Toujours installé

La commande **`dotfiles-guide`** affiche le tutoriel complet ; `dotfiles-guide <sujet>` en affiche une seule partie (`dotfiles-guide hyde`, `dotfiles-guide économiseur`…).

---

## Aide-mémoire des raccourcis

**Façon Mac (`macos-keys`)** : Alt est à la place de Cmd.

| Raccourci | Action |
|---|---|
| Alt+C / V / X | copier / coller / couper |
| Alt+A | tout sélectionner |
| Alt+Z / Alt+Maj+Z | annuler / rétablir |
| Alt+S / Alt+F | enregistrer / rechercher |
| Alt+T / Alt+W / Alt+Maj+T | nouvel onglet / fermer l'onglet / rouvrir le dernier fermé |
| Alt+L / Alt+R | barre d'adresse / recharger |
| Alt+1…9 | aller à l'onglet n° (marche en AZERTY) |
| Alt+← / → | début / fin de ligne |
| Alt+↑ / ↓ | début / fin du document |
| Alt+Effacer / Alt+Suppr | effacer jusqu'au début / à la fin de la ligne |
| Super+Q | fermer la fenêtre (Super+W marche toujours) |
| Ctrl+Alt+Espace | émojis |

**Bureaux et pavé tactile**

| Raccourci | Action |
|---|---|
| Super+Ctrl+← / → | bureau précédent / suivant (`workspace-keys`) |
| Super+Ctrl+↑ / ↓ | page précédente / suivante (`workspace-keys`) |
| 3 doigts ← / → | bureau précédent / suivant (`gestures`) |
| 3 doigts ↑ / ↓ | page précédente / suivante (`gestures`) |
| Super+L | changer la disposition du bureau : mosaïque, défilement, flottant |
| Super+Ctrl+F | fenêtre en pleine page ↔ demi-page (`scrolling-layout`) |
| Super+J | deux fenêtres sur la même page ↔ une page chacune (`scrolling-layout`) |
| Tap à 3 doigts, puis glisser à 3 doigts ↑ / ↓ | zoomer / dézoomer (`zoom`) |
| Clic à 3 doigts maintenu, puis glisser ↑ / ↓ | zoomer / dézoomer (`zoom`) |
| Double clic à 3 doigts | vue normale ↔ dernier zoom |

Avec `vertical-workspaces`, les flèches s'échangent : ↑/↓ changent de bureau et ←/→ tournent les pages, au clavier comme à 3 doigts. Le zoom reste sur ↑/↓.
| Super+R, puis flèches | redimensionner la fenêtre (`resize-mode`) |
| Super+Ctrl+Alt+P | remettre d'aplomb le pavé tactile (`touchpad-reset`) |
| Super+Ctrl+Alt+I | réactiver le pavé tactile coupé (`dashboard`) |
| Super+Ctrl+Alt+H | afficher les Hz réels de l'écran (`adaptive-refresh`) |
| Super+P | portable seul · externe seul · étendre · dupliquer · présentation (`screens`) |
| Super+Maj+S | capture d'écran (`screenshot-keys`) |

**Presse-papiers (`clipboard`)**

| Raccourci | Action |
|---|---|
| Alt+Maj+V | ouvrir l'historique |
| Entrée ou clic | remettre l'élément dans le presse-papiers |
| Maj+Entrée | le remettre et le coller tout de suite |
| Alt+P | épingler / désépingler |
| Alt+A, Alt+B… | reprendre l'élément épinglé à cette lettre |
| Alt+1…9 | reprendre l'un des 9 derniers éléments |
| Suppr | supprimer l'élément |

La recherche accepte plusieurs mots dans n'importe quel ordre (`github rea` trouve `https://github.com/morluto/rea`). Les éléments épinglés restent en haut et ne sont jamais effacés automatiquement.

**Terminal (zsh et Ghostty)**

| Raccourci | Action |
|---|---|
| → ou Fin | accepter la suggestion grisée (Ctrl+→ : un seul mot) |
| Ctrl+Effacer / Ctrl+Suppr | effacer le mot avant / après |
| Alt+Effacer / Alt+Suppr | effacer jusqu'au début / à la fin de la ligne |
| Alt+← / → · Alt+↑ / ↓ | début / fin de la ligne · de toute la commande |
| Maj (+Ctrl ou +Alt) + flèches | sélectionner par caractère, mot ou ligne |
| Alt+A · Alt+C · Alt+X | tout sélectionner · copier · couper |
| Alt+T / Alt+W | nouvel onglet / fermer l'onglet |

**Neovim**

| Raccourci | Action |
|---|---|
| `<leader>uC` ou `:Theme` | choisir le thème, avec aperçu |
| `:Theme omarchy` | revenir au thème d'Omarchy |
| Ctrl+← / → (insertion) | mot précédent / suivant |
| Ctrl+↑ / ↓ (insertion) | paragraphe précédent / suivant |
| Alt+← / → (insertion) | début / fin de ligne |
| Alt+↑ / ↓ (insertion) | début / fin du fichier |
| Ctrl / Alt + Effacer, Suppr (insertion) | effacer un mot / jusqu'au bout de la ligne |

---

## Les commandes

Les commandes que le dépôt ajoute, à taper dans le terminal. Chacune vient avec l'élément indiqué entre parenthèses.

**Le guide (toujours installé)**

```bash
dotfiles-guide                 # le tutoriel complet
dotfiles-guide hyde            # seulement les parties qui parlent de ce mot (nvim, github, fond, plymouth, économiseur…)
```

**Thèmes HyDE (`hyde-themes`)**

```bash
hyde-theme preview             # une page dans le navigateur avec tous les thèmes : captures, couleurs, palette
hyde-theme list                # la liste des thèmes de la galerie (--refresh pour la mettre à jour)
hyde-theme install "Bad Blood" --set    # installer un thème et l'appliquer tout de suite
hyde-theme install "Tundra"   # seulement l'installer : il apparaît dans Super+Ctrl+T
hyde-theme install "A" "B" --missing    # en installer plusieurs, en sautant ceux déjà là
hyde-theme installed           # les thèmes HyDE déjà convertis sur cette machine
hyde-theme remove "Bad Blood"  # en retirer un
```

**Économiseur d'écran (`screensaver`)**

```bash
screensaver-text               # le texte actuel, les polices de la rotation et leur taille
screensaver-text set "Bonjour" # changer le texte
screensaver-text preview       # voir le rendu dans le terminal, sans rien changer (--text "Essai" pour essayer un texte)
screensaver-text fonts shadow  # les polices disponibles (filtrées par un mot)
screensaver-text add Doom      # ajouter une police · remove 3 Basic pour en retirer · only … pour ne garder que celles-là
screensaver-text reset         # revenir aux huit polices par défaut
omarchy launch screensaver force   # voir l'économiseur tout de suite
```

**Session (`session-restore`)**

```bash
dotfiles-session show          # ce qui sera rouvert au prochain démarrage
dotfiles-session log           # ce que la dernière réouverture a fait, fenêtre par fenêtre (--all : tout)
dotfiles-session save          # enregistrer la session tout de suite
dotfiles-session clear         # ne rien rouvrir au prochain démarrage (une fois)
dotfiles-session restore       # rouvrir maintenant la session enregistrée
dotfiles-session map           # à faire une fois : rattacher les onglets Ghostty ouverts avant l'installation (chacun s'affiche un instant)
```

**Pavé tactile (`touchpad-reset`)**

```bash
touchpad-reset                 # remettre le pavé d'aplomb (comme Super+Ctrl+Alt+P)
touchpad-reset --soft          # version légère : Hyprland l'éteint et le rallume
```

**Écran (`adaptive-refresh`)**

```bash
hz                             # les Hz réels de l'écran en direct (Ctrl+C pour quitter)
hz --once                      # une seule mesure
hz --toggle                    # dans une petite fenêtre flottante (comme Super+Ctrl+Alt+H)
```

**Plusieurs écrans (`screens`)**

```bash
dotfiles-screens mode extend         # laptop · external · extend · mirror (comme Super+P)
dotfiles-screens place DP-3 left     # mettre l'écran DP-3 à gauche (right · above · below)
dotfiles-screens present             # démarrer / arrêter le mode présentation
dotfiles-screens share DP-3          # l'écran partagé d'office en présentation (ask : toujours demander)
```

**Serveurs de dev (`whichport`)**

```bash
whichport                      # parcourir, ouvrir et arrêter les serveurs qui tournent (? pour l'aide)
whichport list                 # les afficher et quitter (--json pour un script)
```

**Applications en terminal (`apps`)**

```bash
tree                           # l'arborescence du dossier
glow README.md                 # lire un fichier Markdown mis en forme
pacseek                        # chercher et installer des paquets, AUR compris
```

**QR codes (`dashboard`)**

```bash
dotfiles-qr                    # sélectionner une zone de l'écran : une fenêtre montre tout ce que contient chaque QR code
dotfiles-qr photo.png          # pareil pour une image, dans le terminal
```

Pour chaque QR code trouvé : son type (lien, Wi-Fi, contact, code de double authentification…), son **contenu intégral**, les **caractères cachés** rendus visibles (espaces invisibles, inversions de sens d'écriture…), le texte ajouté autour d'un lien, et pour chaque lien son **vrai domaine**, ses paramètres (suivi publicitaire signalé) et les pièges courants (lien raccourci, « @ » trompeur, lettres d'un autre alphabet). Ensuite : ouvrir le lien, le copier (avec ou sans suivi) ou copier tout le contenu. C'est aussi ce que fait la tuile « Lire un QR code à l'écran » du tableau de bord. Rien ne passe par les notifications ni l'historique du presse-papiers, car un QR code peut contenir un secret.

**Pratique au quotidien**

```bash
commande | wl-copy             # mettre la sortie d'une commande dans le presse-papiers (et son historique)
commande 2>&1 | wl-copy        # avec les messages d'erreur
omarchy-shell lock preview     # voir l'écran de verrouillage sans verrouiller (lockscreen-info)
p10k configure                 # refaire le style du prompt (zsh-p10k)
```

`rm`, `cp` et `mv` gardent leur nom : avec `zsh-progress`, ils affichent simplement leurs barres de progression.

<details>
<summary>Ce qui tourne tout seul en arrière-plan</summary>

Ces programmes sont lancés automatiquement ; tu n'as pas à les utiliser, mais tu peux les croiser dans `systemctl --user status` :

| Service | Élément | Rôle |
|---|---|---|
| `dotfiles-session` | `session-restore` | garde l'instantané de la session et la rouvre à la connexion |
| `screensaver-lock` | `idle-lock` | verrouille quand tu reviens de l'économiseur |
| `screensaver-rotate` | `screensaver` | change la police de l'économiseur à chaque effet |
| `zoom-lock-guard` | `zoom` | remet le zoom à la normale pendant le verrouillage, puis le rétablit |

Et des scripts appartenant à root, appelés par sudo ou au réveil : `advrm` (`rm` avec barres), `sudo-auth-notify` et `sudo-prompt` (`sudo-notify`, `sudo-prompt`), `touchpad-rebind` (`touchpad-reset`).
</details>

---

## Choisir ses éléments

```bash
./install.sh                         # le menu, avec tes choix actuels cochés
./install.sh zoom sysstats           # ajouter des éléments (seulement eux sont installés)
./install.sh --disable macos-keys    # en retirer
./install.sh --list                  # la liste de tous les éléments et leur défaut
./install.sh --yes                   # tout réappliquer sans question
```

Avec des éléments nommés, le script ne touche **qu'à eux** : le reste de ta config n'est ni réinstallé ni retouché.

**Comment marchent les cases cochées par défaut ?**

- Les défauts sont dans la liste `ITEMS`, en haut d'`install.sh` : chaque ligne est `nom|on|texte du menu` ou `nom|off|…`.
- **Sur une nouvelle machine**, le menu coche exactement les éléments en `on`.
- **Sur ta machine**, le menu coche **tes choix enregistrés** (`~/.config/dotfiles/selection`), qui passent avant les défauts : changer un défaut ne désinstalle rien chez toi. Seul un élément **nouveau** en `on` est ajouté tout seul.
- Pour voir le menu tel qu'un nouvel utilisateur le verra, sans rien toucher : `XDG_CONFIG_HOME=$(mktemp -d) ./install.sh`, puis **Échap**.

<details>
<summary>Autres options et réglages à la main</summary>

```bash
./install.sh --all            # tout installer
./install.sh --files-only     # copier les fichiers seulement : ni paquets, ni sudo, ni session
./install.sh --link           # des liens vers le dépôt au lieu de copies (voir plus bas)
./install.sh --copy           # revenir aux copies
```

Pour couper un réglage sans relancer le script :

- **Hyprland :** passer la ligne à `false` dans `~/.config/hypr/dotfiles.lua`, puis `hyprctl reload`.
- **zsh :** mettre `0` dans `~/.config/zsh/dotfiles.zsh`, puis `exec zsh`.
- **Ghostty :** commenter la ligne `config-file` concernée à la fin de `~/.config/ghostty/config`.

Le prochain `./install.sh` réécrit ces fichiers d'après tes choix enregistrés : pour qu'un changement dure, passe par `--disable`.

Les réglages internes d'un élément sont en haut de son module, dans `modules/<élément>/module.sh` : `THEME_NAME` (thème), `PLYMOUTH_THEME` (écran de démarrage), `IDLE_SCREENSAVER` et `IDLE_BLANK` (délais de veille)…
</details>

---

## Problèmes fréquents

**Après l'installation, quelque chose ne marche pas encore (AltGr+O, accents ^ ¨, zsh dans les autres applis…)**
Déconnecte-toi puis reconnecte-toi une fois (Super+Échap → Logout). Certains réglages ne s'appliquent qu'à une nouvelle session ; le script te le signale dans un encadré jaune à la fin.

**Un élément mis en `off` dans `ITEMS` reste coché dans mon menu**
C'est normal : ton menu montre tes choix enregistrés. Voir [Choisir ses éléments](#choisir-ses-éléments). Pour le décocher chez toi : `./install.sh --disable <élément>`.

**git refuse de commiter : « Please tell me who you are »**
Le repo a été cloné sans alias de compte (`github.com`). Donne-lui un compte : `git remote set-url origin git@github-<compte>:<owner>/<repo>.git`.

**Le micro intégré n'enregistre rien (Framework 13 AMD)**
Active `builtin-mic`, puis redémarre si le script te le demande : certains noyaux ne démarrent pas ce micro.

**L'économiseur ne se lance pas**
Vérifie qu'il n'est pas désactivé : Super+Espace → Trigger → Toggle → Screensaver On. Après une modification à la main des délais dans `~/.config/omarchy/shell.json`, lance `omarchy restart shell`.

---

## Pour aller plus loin

### Plusieurs comptes GitHub

`./install.sh git-ssh` pose ses questions dès le début : pour chaque compte, un alias (`hmd` ou `github-hmd`, c'est le même), un nom et un email. Il crée une clé SSH par compte (`~/.ssh/id_ed25519_github-<alias>`, la clé publique est affichée et copiée), un hôte `github-<alias>` dans `~/.ssh/config`, et l'identité git du compte, choisie d'après l'adresse du dépôt.

Colle ensuite chaque clé publique dans le bon compte GitHub (https://github.com/settings/ssh/new), puis :

```bash
ssh -T github-hmd                                   # → « Hi <compte> ! »
git clone git@github-hmd:<compte>/<repo>.git        # le repo garde ce compte pour ses commits
git remote set-url origin git@github-hmd:<org>/<repo>.git   # pour un repo déjà cloné
./install.sh git-ssh                                # ajouter un compte
```

### L'orientation des bureaux

| | Bureaux | Nouvelles pages | Changer de bureau | Tourner les pages |
|---|---|---|---|---|
| **Par défaut** | côte à côte | vers le bas | ←/→ | ↑/↓ |
| **`vertical-workspaces`** | l'un au-dessus de l'autre | vers la droite | ↑/↓ | ←/→ |

Les flèches valent pour Super+Ctrl et pour le glisser à 3 doigts. Pour changer, à tout moment et sans fermer tes fenêtres :

```bash
./install.sh vertical-workspaces             # bureaux verticaux, pages vers la droite
./install.sh --disable vertical-workspaces   # bureaux côte à côte, pages vers le bas
```

Le choix est retenu pour les installations suivantes. Pour essayer sans l'installeur : `workspaces = "vertical"` dans `~/.config/hypr/dotfiles.lua`, puis `hyprctl reload`.

### L'économiseur d'écran

```bash
screensaver-text                          # texte, polices et taille de chaque rendu
screensaver-text set "Bonjour"            # changer le texte
screensaver-text add Bloody "Doom"        # ajouter des polices (screensaver-text fonts pour la liste)
screensaver-text remove 3 Basic           # en retirer, par numéro ou par nom
screensaver-text only "ANSI Shadow@grand" # ne garder que celles-là
screensaver-text reset                    # les huit polices par défaut
screensaver-text preview Doom --text "Essai"   # aperçu, sans rien changer
omarchy launch screensaver force          # le voir tout de suite
```

`@grand` dessine des lettres deux fois plus hautes (pour les polices en blocs), `@large` évite que les lettres soient resserrées. Une police plus large que l'écran est écartée.

### Où vont les fichiers

| Dans le dépôt | Sur la machine |
|---|---|
| `modules/zsh/zshrc`, `p10k.zsh` | `~/.zshrc`, et `~/.p10k.zsh` seulement avec `zsh-p10k-style`. Tes ajouts perso : `~/.zshrc.local` |
| `modules/ghostty/*.conf` | `~/.config/ghostty/dotfiles/`, inclus depuis `~/.config/ghostty/config` |
| `modules/hyprland/features/*.lua` | `~/.config/hypr/dotfiles/`, chargés par `~/.config/hypr/dotfiles.lua` |
| `modules/omarchy-plugins/*`, `modules/whichport/plugin` | `~/.config/omarchy/plugins/` |
| `modules/screensaver/` | `~/.local/bin/screensaver-text`, `screensaver-rotate` ; les textes dessinés dans `~/.config/omarchy/branding/screensaver.d/` |
| `modules/session/` | `~/.local/bin/dotfiles-session` et son service ; l'instantané dans `~/.local/state/dotfiles/session.json` |

Les fichiers d'Omarchy ne sont pas modifiés, à une ligne près (`require("hypr.dotfiles")` dans `hyprland.lua`) : ses mises à jour continuent de s'appliquer.

**Jamais dans le dépôt :** les clés SSH privées (de nouvelles sont générées sur chaque machine), le texte de l'économiseur, tes noms et emails git, la connexion à `gh` (`gh auth login`), l'historique du presse-papiers et de zsh.

### Migrer une machine déjà configurée à la main

Si les mêmes réglages sont déjà écrits dans les fichiers d'Omarchy, les installer une deuxième fois les ferait tourner en double (un Alt+V qui colle deux fois). Le script le détecte et n'installe pas la partie Hyprland tant qu'ils sont là. Pour passer la machine sur le dépôt :

```bash
omarchy refresh config hypr/bindings.lua      # chaque refresh sauvegarde l'ancien fichier
omarchy refresh config hypr/input.lua
omarchy refresh config hypr/looknfeel.lua
omarchy refresh config hypr/hyprland.lua
omarchy refresh config ghostty/config
rm ~/.config/hypr/zoom.lua
./install.sh --yes
```

L'échelle de l'écran reste dans `hypr/monitors.lua`. Si les Hz adaptatifs ont été réglés à la main (lignes `vrr` et `no_hardware_cursors` dans `hypr/monitors.lua`, raccourci `hz --toggle`), retire ces lignes aussi.

### Modifier sa config directement dans le dépôt (`--link`)

Avec `./install.sh --link`, le script met des liens vers le dépôt au lieu de copies : modifier `~/.zshrc` ou `~/.config/hypr/dotfiles/zoom.lua` modifie le dépôt, il ne reste qu'à commiter. Le choix est retenu ; `./install.sh --copy` revient aux copies. Les services systemd et les fichiers générés restent copiés. Après avoir modifié un plugin de la barre : `omarchy-shell shell rescanPlugins`.

### Ajouter une fonctionnalité

- **Un réglage Hyprland :** un fichier dans `modules/hyprland/features/` qui renvoie `function(settings) … end`, une ligne dans `HYPR_FEATURES` (`modules/hyprland/module.sh`) et une dans `ITEMS` (`install.sh`).
- **Autre chose :** une fonction `module_<nom>` dans `modules/<nom>/module.sh`, ajoutée à `MODULES` et à `ITEMS` dans `install.sh`.

Puis `./install.sh <nom>` pour l'essayer, et commite.

### Crédits

Les plugins `dotfiles.clipboard` et `dotfiles.emojis` sont des copies modifiées du gestionnaire de presse-papiers et du sélecteur d'émojis d'Omarchy (licence MIT) : ils ne suivent pas les mises à jour des originaux. Le plugin AirPods vient de [omarchy-airpods](https://github.com/SotoAugusto/omarchy-airpods).
