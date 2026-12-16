-- Markdown drawn right in Neovim (render-markdown.nvim, from LazyVim's
-- lang.markdown extra): headings as coloured bands with an icon, code blocks
-- in a frame with their language, round tables, clearer bullets, checkboxes
-- and quotes. The raw text comes back on the line being edited and in
-- insert mode, so typing is never in the way.
--
--   <leader>um        turn the rendering off / on
--   <leader>cp        preview in the browser (markdown-preview, from the extra)
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      -- Rendered in normal mode; plain text while typing
      render_modes = { "n", "c", "t" },
      heading = {
        sign = false,
        icons = { "󰲡 ", "󰲣 ", "󰲥 ", "󰲧 ", "󰲩 ", "󰲫 " },
        width = "block",
        left_pad = 1,
        right_pad = 2,
        border = true,
      },
      code = {
        sign = false,
        width = "block",
        left_pad = 2,
        right_pad = 4,
        border = "thin",
        language_pad = 1,
      },
      bullet = { icons = { "●", "○", "◆", "◇" } },
      checkbox = {
        unchecked = { icon = "󰄱 " },
        checked = { icon = "󰱒 " },
      },
      quote = { icon = "▋" },
      pipe_table = { preset = "round" },
      -- No LaTeX here: its parser and converters aren't installed
      latex = { enabled = false },
    },
  },
}
