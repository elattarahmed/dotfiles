-- Touchpad navigation on the scrolling layout (item scrolling-layout), where
-- workspaces sit side by side and each workspace's windows are pages stacked
-- downwards (scrolling_columns.lua):
--   3-finger swipe left/right   previous / next workspace
--   3-finger swipe up/down      scroll through the pages of the workspace
-- Zoom stays on the touchpad too: 3-finger click held, then drag up/down
-- (see zoom.lua). On a workspace still on the dwindle layout, up/down does
-- nothing: Super + L switches it to scrolling.
return function()
  hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })
  hl.gesture({ fingers = 3, direction = "vertical", action = "scroll_move" })
end
