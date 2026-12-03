-- The screensaver on a normal workspace instead of Omarchy's special one.
--
-- Omarchy opens the screensaver on special:screensaver-<monitor>. A special
-- workspace is drawn over the regular one, so Hyprland recomposed the whole
-- workspace underneath on every one of the screensaver's 120 frames per
-- second: measured, Hyprland kept the GPU ~65 % busy and the fans loud. On a
-- normal workspace the same screensaver costs ~25 %.
--
-- The screensaver window moves to workspace 90 (+ the monitor id) as soon as
-- it opens; once it is gone, each monitor goes back to the workspace it showed.
local CLASS = "org.omarchy.screensaver"
local BASE = 90

return function()
  local moved = {}   -- window address -> monitor name
  local back = {}    -- monitor name -> workspace to return to

  hl.on("window.open", function(window)
    if not window or (window.class ~= CLASS and window.initial_class ~= CLASS) then return end
    local address = window.address
    -- Let Omarchy's rules (special workspace, fullscreen) land first
    hl.timer(function()
      local w = hl.get_window("address:" .. address)
      local monitor = w and w.monitor
      if not monitor then return end
      if back[monitor.name] == nil then
        -- The regular workspace under the special one
        local shown = hl.get_active_workspace(monitor.name)
        if shown and not shown.special then back[monitor.name] = shown.name end
      end
      moved[address] = monitor.name
      local target = { workspace = tostring(BASE + monitor.id), follow = true, window = "address:" .. address }
      hl.dispatch(hl.dsp.window.move(target))
      hl.dispatch(hl.dsp.window.fullscreen({ mode = "fullscreen", action = "set", window = "address:" .. address }))
    end, { type = "oneshot", timeout = 1 })
  end)

  local function closed(window)
    local address = window and window.address
    local monitor = address and moved[address]
    if not monitor then return end
    moved[address] = nil
    for _, m in pairs(moved) do
      if m == monitor then return end   -- another screensaver still on that monitor
    end
    local workspace = back[monitor]
    back[monitor] = nil
    if workspace then hl.dispatch(hl.dsp.focus({ workspace = workspace })) end
  end
  hl.on("window.close", closed)
  hl.on("window.destroy", closed)
end
