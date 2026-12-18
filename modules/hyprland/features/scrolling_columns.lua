-- The scrolling layout (item scrolling-layout) as pages stacked downwards: a
-- new window takes a whole page below the others (3-finger swipe up/down,
-- SUPER + CTRL + UP/DOWN), while workspaces sit side by side. Omarchy's
-- default was a strip going right with 0.49 columns, two shrunk windows side
-- by side.
--
--   SUPER + CTRL + F   on a scrolling workspace: this window full page <-> half
--                      page (two one above the other); elsewhere Omarchy's own
--                      tiled full screen, as before
local DIRECTION = "down"
local TILED_FULLSCREEN = "omarchy-hyprland-window-tiled-fullscreen-toggle"

-- The active window's size along the strip, as a share of its screen
-- (logical pixels): its height when pages stack downwards
local function share(win)
  local m = win and win.monitor
  if not (m and m.scale and m.scale > 0 and win.size) then return nil end
  if DIRECTION == "down" or DIRECTION == "up" then
    return m.height and win.size.y and win.size.y / (m.height / m.scale)
  end
  return m.width and win.size.x and win.size.x / (m.width / m.scale)
end

return function()
  -- A window alone on its workspace stays a full page (column_width), but no
  -- longer forced to fill the screen: SUPER + CTRL + F can halve it too
  hl.config({ scrolling = {
    direction = DIRECTION, column_width = 1.0, explicit_column_widths = "0.5, 1.0",
    fullscreen_on_one_column = false,
  } })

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
