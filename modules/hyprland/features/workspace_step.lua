-- Not a feature: what workspace_keys.lua and gestures.lua share to go to the
-- previous / next workspace of the focused monitor, skipping empty ones; past
-- the last one, a new empty workspace.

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

return function(step)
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
