-- Slide between workspaces (Omarchy turns this animation off by default), the
-- way they follow each other: sideways, or up and down with
-- settings.workspaces = "vertical" (see gestures.lua).
return function(settings)
  hl.animation({
    leaf = "workspaces", enabled = true, speed = 4, bezier = "easeOutQuint",
    style = settings.workspaces == "vertical" and "slidevert" or "slide",
  })
end
