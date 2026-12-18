-- Columns of the scrolling layout (item scrolling-layout): a new window takes
-- a whole page, the others sit on the pages beside it (3-finger swipe
-- left/right, SUPER + CTRL + LEFT/RIGHT). Omarchy's default was 0.49, two
-- shrunk windows side by side.
--
--   SUPER + CTRL + F   on a scrolling workspace: this window full page <-> half
--                      page (two side by side); elsewhere Omarchy's own tiled
--                      full screen, as before
local TILED_FULLSCREEN = "omarchy-hyprland-window-tiled-fullscreen-toggle"

return function()
  hl.config({ scrolling = { column_width = 1.0, explicit_column_widths = "0.5, 1.0" } })

  hl.unbind("SUPER + CTRL + F")
  o.bind("SUPER + CTRL + F", "Full page / half page (tiled full screen elsewhere)", function()
    local ws = hl.get_active_workspace()
    if ws and ws.tiled_layout == "scrolling" then
      hl.dispatch(hl.dsp.layout("colresize +conf"))
    else
      hl.exec_cmd(TILED_FULLSCREEN)
    end
  end)
end
