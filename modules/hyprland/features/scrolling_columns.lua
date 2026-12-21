-- The scrolling layout (item scrolling-layout) as pages stacked downwards: a
-- new window takes a whole page below the others (3-finger swipe up/down,
-- SUPER + CTRL + UP/DOWN), while workspaces sit side by side. With
-- settings.workspaces = "vertical" (item vertical-workspaces) it is the other
-- way round: pages go right and workspaces sit one above the other. Omarchy's
-- default was a strip going right with 0.49 columns, two shrunk windows side
-- by side.
--
--   SUPER + CTRL + F   on a scrolling workspace: this window full page <-> half
--                      page (two halves on screen); elsewhere Omarchy's own
--                      tiled full screen, as before
--   SUPER + J          on a scrolling workspace: two windows on one page <->
--                      one page each; elsewhere Omarchy's own split toggle, as
--                      before
local pages_down = true   -- pages stacked downwards, or going right
local TILED_FULLSCREEN = "omarchy-hyprland-window-tiled-fullscreen-toggle"

-- The active window's size along the strip, as a share of its screen
-- (logical pixels): its height when pages stack downwards, else its width
local function share(win)
  local m = win and win.monitor
  if not (m and m.scale and m.scale > 0 and win.size) then return nil end
  if pages_down then
    return m.height and win.size.y and win.size.y / (m.height / m.scale)
  end
  return m.width and win.size.x and win.size.x / (m.width / m.scale)
end

-- Tiled windows of the active workspace sharing the active window's page (at
-- the same place along the strip), and whether a page follows
local function page_mates(win, ws)
  local axis = pages_down and "y" or "x"
  local n, more = 0, false
  for _, w in ipairs(ws:get_windows() or {}) do
    if w.address ~= win.address and not w.floating and w.at and win.at then
      if math.abs(w.at[axis] - win.at[axis]) < 8 then n = n + 1 end
      if w.at[axis] > win.at[axis] + 8 then more = true end
    end
  end
  return n, more
end

-- One page with two windows <-> one page each
local function toggle_page()
  local ws, win = hl.get_active_workspace(), hl.get_active_window()
  if not (ws and win) or ws.tiled_layout ~= "scrolling" then
    hl.dispatch(hl.dsp.layout("togglesplit"))
    return
  end
  local mates, more = page_mates(win, ws)
  if mates > 0 then
    hl.dispatch(hl.dsp.layout("expel"))
  else
    -- Take the next page in, or the previous one from the last page
    hl.dispatch(hl.dsp.layout(more and "consume_or_expel next" or "consume_or_expel prev"))
  end
end
-- For `hyprctl eval "dotfiles_toggle_page()"`
_G.dotfiles_toggle_page = toggle_page

return function(settings)
  pages_down = settings.workspaces ~= "vertical"

  -- A window alone on its workspace stays a full page (column_width), but no
  -- longer forced to fill the screen: SUPER + CTRL + F can halve it too
  hl.config({ scrolling = {
    direction = pages_down and "down" or "right", column_width = 1.0, explicit_column_widths = "0.5, 1.0",
    fullscreen_on_one_column = false,
  } })

  hl.unbind("SUPER + J")
  o.bind("SUPER + J", "Two windows on one page / one page each (split toggle elsewhere)", toggle_page)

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
