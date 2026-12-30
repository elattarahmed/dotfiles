-- Several screens (see dotfiles-screens): SUPER + P picks what they show, and
-- a set of screens connected again takes back the arrangement it had.
return function()
  o.bind("SUPER + P", "Screens: laptop, external, extend, mirror, present", "dotfiles-screens menu")

  hl.on("hyprland.start", function()
    hl.exec_cmd("dotfiles-screens login")
  end)

  -- After Omarchy has given the new screen its own mode, scale and position
  hl.on("monitor.added", function()
    hl.timer(function() hl.exec_cmd("dotfiles-screens apply") end, { timeout = 1200, type = "oneshot" })
  end)
end
