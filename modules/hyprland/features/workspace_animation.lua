-- Slide between workspaces (Omarchy turns this animation off by default),
-- vertically: workspaces stack up and down like niri's (see gestures.lua).
return function()
  hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "easeOutQuint", style = "slidevert" })
end
