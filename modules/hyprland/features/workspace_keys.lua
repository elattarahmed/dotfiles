-- Workspaces side by side, each workspace's windows stacked downwards as
-- pages (scrolling layout, see scrolling_columns.lua):
--   SUPER + CTRL + LEFT / RIGHT   previous / next workspace; past the last one,
--                                 a new empty workspace
--   SUPER + CTRL + UP / DOWN      previous / next page (window above / below
--                                 in other layouts)
-- (Was: grouped window focus; SUPER + ALT + TAB still cycles a group.)

-- Workspaces of the focused monitor holding windows, by id
local function busy_ids()
  local active = hl.get_active_workspace()
  local monitor = active and active.monitor and active.monitor.name
  local ids = {}
  for _, ws in ipairs(hl.get_workspaces()) do
    if not ws.special and ws.id > 0 and not ws.is_empty
      and (not monitor or (ws.monitor and ws.monitor.name == monitor)) then
      ids[#ids + 1] = ws.id
    end
  end
  table.sort(ids)
  return ids, active
end

local function go(step)
  local ids, active = busy_ids()
  if not active then return end
  local current, target = active.id, nil
  if step < 0 then
    for i = #ids, 1, -1 do
      if ids[i] < current then target = ids[i]; break end
    end
  else
    for _, id in ipairs(ids) do
      if id > current then target = id; break end
    end
    -- Past the last workspace with windows: an empty one, unless already there
    if not target and not active.is_empty then target = current + 1 end
  end
  if target then hl.dispatch(hl.dsp.focus({ workspace = tostring(target) })) end
end

return function()
  for _, key in ipairs({ "LEFT", "RIGHT", "UP", "DOWN" }) do
    hl.unbind("SUPER + CTRL + " .. key)
  end
  o.bind("SUPER + CTRL + LEFT", "Previous workspace", function() go(-1) end)
  o.bind("SUPER + CTRL + RIGHT", "Next workspace", function() go(1) end)
  o.bind("SUPER + CTRL + UP", "Previous page", hl.dsp.focus({ direction = "u" }))
  o.bind("SUPER + CTRL + DOWN", "Next page", hl.dsp.focus({ direction = "d" }))
end
