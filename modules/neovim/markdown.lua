-- Markdown drawn right in Neovim (render-markdown.nvim, from LazyVim's
-- lang.markdown extra): headings as coloured bands with an icon, code blocks
-- in a frame with their language, round tables, clearer bullets, checkboxes
-- and quotes. Only the line under the cursor shows its raw text, in every
-- mode, so the line being written stands out from the rendered rest.
--
--   <leader>um        turn the rendering off / on
--   <leader>cp        preview in the browser (markdown-preview, from the extra)
return {
  {
    "MeanderingProgrammer/render-markdown.nvim",
    opts = {
      -- Rendered in every mode, insert included: only the line under the
      -- cursor shows its raw text, so the line being written stands out from
      -- the rendered rest (neovim-edit-style tints it by mode)
      render_modes = true,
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
