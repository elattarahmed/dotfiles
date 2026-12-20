-- Not a feature: the swipe gestures.lua turns pages with. The pages follow the
-- fingers, and letting go before half way puts them back, by the same rules as
-- Hyprland's own workspace swipe (same settings: gestures.workspace_swipe_
-- distance, _cancel_ratio and _min_speed_to_force). Its scroll_move isn't used
-- because it needs a much longer swipe and can jump two pages on a quick one.
--
-- page_swipe(vertical) returns the callbacks of a gesture along that axis.

local function setting(name, default)
  return tonumber(hl.get_config("gestures." .. name)) or default
end

-- While the fingers are down: no animation, so that the page is under them and
-- not catching up, and windows that refuse focus. Hyprland focuses the window
-- in the middle after each move of the strip, which puts the strip right back
-- on that window's page, whatever scrolling.follow_focus says.
local held = nil

local function refuse_focus(address, refuse)
  hl.dispatch(hl.dsp.window.set_prop({
    prop = "no_focus", value = refuse and "1" or "unset", window = "address:" .. address,
  }))
end

local function hold(ws)
  held = { animations = hl.get_config("animations.enabled"), windows = {} }
  for _, w in ipairs(ws:get_windows() or {}) do
    if not w.floating then
      held.windows[#held.windows + 1] = w.address
      refuse_focus(w.address, true)
    end
  end
  hl.config({ animations = { enabled = false } })
end

local function release()
  if not held then return end
  hl.config({ animations = { enabled = held.animations } })
  for _, address in ipairs(held.windows) do
    if hl.get_window("address:" .. address) then refuse_focus(address, false) end
  end
  held = nil
end

-- A reload in the middle of a swipe forgets it: let those windows take focus again
for _, w in ipairs(hl.get_windows() or {}) do refuse_focus(w.address, false) end

return function(vertical)
  local axis = vertical and "y" or "x"
  local before, after = vertical and "u" or "l", vertical and "d" or "r"
  local s = nil   -- the swipe going on

  -- Whether pages come before and after the window's one
  local function neighbours(win, ws)
    local prev, next = false, false
    for _, w in ipairs(ws:get_windows() or {}) do
      if not w.floating and w.at then
        if w.at[axis] < win.at[axis] - 8 then prev = true end
        if w.at[axis] > win.at[axis] + 8 then next = true end
      end
    end
    return prev, next
  end

  local function move_to(target)
    local step = tonumber(string.format("%.2f", target - s.moved))
    if step == 0 then return end
    hl.dispatch(hl.dsp.layout(string.format("move %+.2f", step)))
    s.moved = s.moved + step
  end

  local function start()
    release()
    local win = hl.get_active_window()
    local ws = win and win.workspace
    s = { total = 0, moved = 0, speed = 0, updates = 0, distance = setting("workspace_swipe_distance", 300) }
    s.low, s.high = -s.distance, s.distance
    local m = win and win.monitor
    if not (ws and win.at and m and m.scale and m.scale > 0) or ws.tiled_layout ~= "scrolling"
      or win.floating or (win.fullscreen or 0) ~= 0 then
      return   -- nothing to pull: only the end of the swipe counts
    end
    local prev, next = neighbours(win, ws)
    s.low, s.high = next and -s.distance or 0, prev and s.distance or 0
    s.window = win.address
    s.ratio = (vertical and m.height or m.width) / m.scale / s.distance
    hold(ws)
  end

  local function update(e)
    if not s then return end
    local delta = e.delta[axis]
    s.speed = (s.speed * s.updates + math.abs(delta)) / (s.updates + 1)
    s.updates = s.updates + 1
    s.total = math.max(s.low, math.min(s.high, s.total + delta))
    if s.window and held then move_to(s.total * s.ratio) end
  end

  local function finish()
    if not s then return end
    if s.window and held then
      -- Back where it started, then turn the page as the keyboard does: what is
      -- on screen glides from where the fingers left it
      hl.config({ animations = { enabled = held.animations } })
      move_to(0)
      release()
      local now = hl.get_active_window()
      if not now or now.address ~= s.window then
        hl.dispatch(hl.dsp.focus({ window = "address:" .. s.window }))
      end
    end
    local far = math.abs(s.total) >= s.distance * setting("workspace_swipe_cancel_ratio", 0.5)
    local force = setting("workspace_swipe_min_speed_to_force", 30)
    if math.abs(s.total) >= 2 and (far or (force > 0 and s.speed >= force)) then
      -- Fingers up: what is below comes up, like scrolling a document
      hl.dispatch(hl.dsp.focus({ direction = s.total < 0 and after or before }))
    end
    s = nil
  end

  return { start = start, update = update, finish = finish }
end
