-- Slide between workspaces (Omarchy turns this animation off by default),
-- sideways: workspaces sit side by side (see gestures.lua).
return function()
  hl.animation({ leaf = "workspaces", enabled = true, speed = 4, bezier = "easeOutQuint", style = "slide" })
end
