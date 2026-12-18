-- Columns of the scrolling layout (item scrolling-layout): a new window takes
-- a whole page, the others sit on the pages beside it (3-finger swipe
-- left/right, SUPER + CTRL + LEFT/RIGHT). Omarchy's default was 0.49, two
-- shrunk windows side by side.
--
--   SUPER + CTRL + F   on a scrolling workspace: this window full page <-> half
--                      page (two side by side); elsewhere Omarchy's own tiled
--                      full screen, as before
local TILED_FULLSCREEN = "omarchy-hyprland-window-tiled-fullscreen-toggle"

-- The active window's width as a share of its screen (logical pixels)
local function share(win)
  local m = win and win.monitor
  if not (m and m.width and m.scale and m.scale > 0 and win.size and win.size.x) then return nil end
  return win.size.x / (m.width / m.scale)
end

return function()
  hl.config({ scrolling = { column_width = 1.0, explicit_column_widths = "0.5, 1.0" } })

  hl.unbind("SUPER + CTRL + F")
  o.bind("SUPER + CTRL + F", "Full page / half page (tiled full screen elsewhere)", function()
    local ws = hl.get_active_workspace()
    if ws and ws.tiled_layout == "scrolling" then
      -- An explicit toggle, not the next width in a list: a column left at
      -- another width (Omarchy's 0.49) would only have moved to 0.5
      local s = share(hl.get_active_window())
      hl.dispatch(hl.dsp.layout((s and s > 0.75) and "colresize 0.5" or "colresize 1.0"))
    else
      hl.exec_cmd(TILED_FULLSCREEN)
    end
  end)
end
