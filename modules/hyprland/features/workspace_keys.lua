-- Workspaces follow each other one way, the pages of a workspace (scrolling
-- layout, see scrolling_columns.lua) the other way:
--   SUPER + CTRL + LEFT / RIGHT   previous / next workspace; past the last one,
--                                 a new empty workspace
--   SUPER + CTRL + UP / DOWN      previous / next page (window above / below
--                                 in other layouts)
-- With settings.workspaces = "vertical" (item vertical-workspaces), UP / DOWN
-- change workspace and LEFT / RIGHT turn the pages.
-- (Was: grouped window focus; SUPER + ALT + TAB still cycles a group.)
return function(settings)
  local go = require("hypr.dotfiles.workspace_step")
  local workspace, page = { "LEFT", "RIGHT" }, { "UP", "DOWN" }
  local before, after = "u", "d"
  if settings.workspaces == "vertical" then
    workspace, page = page, workspace
    before, after = "l", "r"
  end

  for _, key in ipairs({ "LEFT", "RIGHT", "UP", "DOWN" }) do
    hl.unbind("SUPER + CTRL + " .. key)
  end
  o.bind("SUPER + CTRL + " .. workspace[1], "Previous workspace", function() go(-1) end)
  o.bind("SUPER + CTRL + " .. workspace[2], "Next workspace", function() go(1) end)
  o.bind("SUPER + CTRL + " .. page[1], "Previous page", hl.dsp.focus({ direction = before }))
  o.bind("SUPER + CTRL + " .. page[2], "Next page", hl.dsp.focus({ direction = after }))
end
