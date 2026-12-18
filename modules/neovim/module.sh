# Neovim spell check in French and English (LazyVim turns spell on for text,
# markdown and git commits, in English only: every French word got a red wave),
# LazyVim's neo-tree file explorer extra, and a colorscheme picked on its own
# whatever the Omarchy theme (<leader>uC or :Theme), and insert mode moves and
# deletes with Ctrl/Alt + arrows/Backspace/Delete like in a browser (the same
# keys as zsh).
# Markdown rendered in Neovim (LazyVim's lang.markdown extra and a styled
# render-markdown.nvim).
# What you edit stands out (modes.nvim, and the raw line in Markdown).
# Items: neovim-spell, neovim-neotree, neovim-themes, neovim-insert-keys, neovim-markdown, neovim-edit-style

module_neovim() {
  local choice="$HOME/.config/nvim/lua/plugins/theme-choice.lua"
  if ! selected neovim-themes && [[ -e $choice || -L $choice ]]; then
    backup "$choice"
    rm -f "$choice"
    ok "Neovim suit de nouveau le thème Omarchy"
  fi
  local keys="$HOME/.config/nvim/plugin/insert-keys.lua"
  if ! selected neovim-insert-keys && [[ -e $keys || -L $keys ]]; then
    backup "$keys"
    rm -f "$keys"
    ok "Neovim · flèches du mode insertion remises par défaut"
  fi
  local markdown="$HOME/.config/nvim/lua/plugins/markdown.lua"
  if ! selected neovim-markdown && [[ -e $markdown || -L $markdown ]] && grep -q 'render-markdown' "$markdown"; then
    backup "$markdown"
    rm -f "$markdown"
    ok "Neovim · rendu Markdown retiré (l'extra lang.markdown reste dans :LazyExtras)"
  fi
  local style="$HOME/.config/nvim/lua/plugins/edit-style.lua"
  if ! selected neovim-edit-style && [[ -e $style || -L $style ]] && grep -q 'modes.nvim' "$style"; then
    backup "$style"
    rm -f "$style"
    ok "Neovim · couleurs d'édition par mode retirées"
  fi
  selected neovim-spell || selected neovim-neotree || selected neovim-themes ||
    selected neovim-insert-keys || selected neovim-markdown || selected neovim-edit-style || return 0
  info "Neovim"

  if selected neovim-insert-keys; then
    if [[ -d $HOME/.config/nvim ]]; then
      install_file "$DOTFILES_DIR/modules/neovim/insert-keys.lua" "$keys"
    else
      warn "pas de config Neovim dans ~/.config/nvim : flèches du mode insertion ignorées"
    fi
  fi

  if selected neovim-themes; then
    if [[ -d $HOME/.config/nvim/lua/plugins ]]; then
      install_file "$DOTFILES_DIR/modules/neovim/theme-choice.lua" "$choice"
    else
      warn "pas de ~/.config/nvim/lua/plugins : sélecteur de thème ignoré"
    fi
  fi

  local lazyvim="$HOME/.config/nvim/lazyvim.json"
  if selected neovim-neotree; then
    if [[ -f $lazyvim ]]; then
      jq '.extras = ((.extras // []) + ["lazyvim.plugins.extras.editor.neo-tree"] | unique)' "$lazyvim" |
        write_file "$lazyvim"
    else
      warn "pas de ~/.config/nvim/lazyvim.json : active l'extra editor.neo-tree avec :LazyExtras"
    fi
  fi

  if selected neovim-markdown; then
    if [[ -f $lazyvim && -d $HOME/.config/nvim/lua/plugins ]]; then
      jq '.extras = ((.extras // []) + ["lazyvim.plugins.extras.lang.markdown"] | unique)' "$lazyvim" |
        write_file "$lazyvim"
      install_file "$DOTFILES_DIR/modules/neovim/markdown.lua" "$markdown"
    else
      warn "pas de config LazyVim dans ~/.config/nvim : active l'extra lang.markdown avec :LazyExtras"
    fi
  fi

  if selected neovim-edit-style; then
    if [[ -d $HOME/.config/nvim/lua/plugins ]]; then
      install_file "$DOTFILES_DIR/modules/neovim/edit-style.lua" "$style"
    else
      warn "pas de ~/.config/nvim/lua/plugins : couleurs d'édition ignorées"
    fi
  fi

  selected neovim-spell || return 0

  local options="$HOME/.config/nvim/lua/config/options.lua"
  if [[ -d $HOME/.config/nvim ]]; then
    ensure_block "$options" 'vim.opt.spelllang = { "fr", "en" }' '-- Spell check in French and English (LazyVim turns spell on for text,
-- markdown and git commits).
vim.opt.spelllang = { "fr", "en" }'
  else
    warn "pas de config Neovim dans ~/.config/nvim, réglage ignoré"
  fi

  # Neovim's own download prompt needs netrw, which LazyVim disables
  local spell="$HOME/.local/share/nvim/site/spell" file
  for file in fr.utf-8.spl fr.utf-8.sug; do
    [[ -s $spell/$file ]] && continue
    is_live || continue
    mkdir -p "$spell"
    if curl -fsSL -o "$spell/$file" "https://ftp.nluug.nl/pub/vim/runtime/spell/$file"; then
      ok "$(pretty "$spell/$file")"
    else
      rm -f "$spell/$file"
      warn "téléchargement de $file impossible"
    fi
  done
}
