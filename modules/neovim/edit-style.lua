-- What you are editing stands out.
--
-- modes.nvim tints the cursor line, its number and the cursor itself by mode:
-- insert, visual, delete, yank… each its own colour, normal mode unchanged.
--
-- In Markdown, render-markdown shows the line under the cursor as raw text
-- while the rest stays rendered: in normal mode that line gets a tint of the
-- theme's heading colour, so the raw line you are about to edit is easy to
-- tell from the rendered text around it. Insert and visual modes keep
-- modes.nvim's colours. Both follow the theme, :Theme included.
--
-- Omarchy keeps Neovim transparent: Normal and even CursorLine have no
-- background colour (plugin/after/transparency.lua). modes.nvim blended its
-- mode colours with nothing and got near black (#09202e in insert mode,
-- invisible on a dark terminal). Every tint here is blended with the
-- terminal's real background instead, read from the Omarchy theme, and
-- modes.nvim's line colours are redone that way right after it sets them.
local RAW_LINE = "DotfilesMarkdownRawLine"
local OPACITY = 0.30
local MODES = { "Copy", "Delete", "Change", "Format", "Insert", "Replace" }

-- "#rrggbb" of a highlight group's attribute, or nil
local function color(group, attr)
  local hl = vim.api.nvim_get_hl(0, { name = group, link = false })
  return hl[attr] and string.format("#%06x", hl[attr]) or nil
end

-- fg mixed into bg, at `alpha`
local function blend(fg, bg, alpha)
  local function channel(hex, i) return tonumber(hex:sub(i, i + 1), 16) end
  local out = {}
  for _, i in ipairs({ 2, 4, 6 }) do
    out[#out + 1] = math.floor(channel(fg, i) * alpha + channel(bg, i) * (1 - alpha) + 0.5)
  end
  return string.format("#%02x%02x%02x", out[1], out[2], out[3])
end

-- The colour the terminal shows behind Neovim: the Omarchy theme's
-- background, else Neovim's own when the theme sets one
local function base()
  local theme = vim.fn.expand("~/.local/state/omarchy/current/theme/colors.toml")
  if vim.fn.filereadable(theme) == 1 then
    for _, line in ipairs(vim.fn.readfile(theme)) do
      local hex = line:match('^%s*background%s*=%s*"(#%x%x%x%x%x%x)"')
      if hex then return hex:lower() end
    end
  end
  return color("Normal", "bg") or color("CursorLine", "bg") or "#1a1b26"
end

local function define_raw_line()
  local accent = color("Title", "fg") or color("Function", "fg") or "#89b4fa"
  vim.api.nvim_set_hl(0, RAW_LINE, { bg = blend(accent, base(), OPACITY) })
end

-- modes.nvim's cursor-line colours, blended with the cursor line instead of
-- the (transparent) background. Visual and select only colour the number.
local function retint_modes()
  local bg = base()
  for _, mode in ipairs(MODES) do
    local accent = color("Modes" .. mode, "bg")
    if accent then
      local line = blend(accent, bg, OPACITY)
      for _, part in ipairs({ "CursorLine", "CursorLineSign", "CursorLineFold" }) do
        vim.api.nvim_set_hl(0, "Modes" .. mode .. part, { bg = line })
      end
      vim.api.nvim_set_hl(0, "Modes" .. mode .. "CursorLineNr", { fg = accent, bg = line, bold = true })
    end
  end
end

local function define()
  retint_modes()
  define_raw_line()
end

-- Point this window's CursorLine at the raw-line tint (Markdown, normal mode)
-- or give it back, keeping every other 'winhighlight' entry
local function set_raw_line(on)
  local entries = {}
  for entry in vim.wo.winhighlight:gmatch("[^,]+") do
    if not entry:match("^CursorLine:") then entries[#entries + 1] = entry end
  end
  if on then entries[#entries + 1] = "CursorLine:" .. RAW_LINE end
  vim.wo.winhighlight = table.concat(entries, ",")
end

local function refresh()
  local markdown = vim.bo.filetype == "markdown"
  local normal = vim.api.nvim_get_mode().mode == "n"
  if markdown and normal then
    set_raw_line(true)
  elseif vim.wo.winhighlight:find("CursorLine:" .. RAW_LINE, 1, true) then
    set_raw_line(false)
  end
end

return {
  {
    "mvllow/modes.nvim",
    event = "VeryLazy",
    opts = {
      set_cursor = true,
      set_cursorline = true,
      set_number = true,
      set_signcolumn = true,
      ignore = {
        "NvimTree", "neo-tree", "lspinfo", "lazy", "mason", "checkhealth", "help", "man",
        "TelescopePrompt", "TelescopeResults", "snacks_picker_input", "snacks_picker_list",
        "snacks_dashboard", "!minifiles",
      },
    },
    config = function(_, opts)
      require("modes").setup(opts)
      -- Set up right after modes.nvim: this ColorScheme handler then runs
      -- after its own, which would otherwise blend with the empty background
      define()
      local group = vim.api.nvim_create_augroup("dotfiles_markdown_raw_line", { clear = true })
      vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = define })
      -- modes.nvim rewrites 'winhighlight' on each mode change: run after it
      vim.api.nvim_create_autocmd({ "ModeChanged", "BufWinEnter", "FileType", "WinEnter" }, {
        group = group,
        callback = function() vim.schedule(refresh) end,
      })
      refresh()
    end,
  },
}
