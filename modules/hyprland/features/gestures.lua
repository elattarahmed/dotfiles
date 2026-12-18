-- niri-style touchpad navigation, on the scrolling layout (item
-- scrolling-layout):
--   3-finger swipe left/right   scroll the strip of columns
--   3-finger swipe up/down      previous / next workspace (they stack vertically)
-- Zoom stays on the touchpad too: 3-finger click held, then drag up/down
-- (see zoom.lua). On a workspace still on the dwindle layout, left/right does
-- nothing: Super + L switches it to scrolling.
return function()
  hl.gesture({ fingers = 3, direction = "horizontal", action = "scroll_move" })
  hl.gesture({ fingers = 3, direction = "vertical", action = "workspace" })
end
