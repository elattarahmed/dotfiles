-- Touchpad navigation on the scrolling layout (item scrolling-layout):
-- workspaces sit side by side and each workspace's windows are pages stacked
-- downwards (scrolling_columns.lua):
--   3-finger swipe left/right   previous / next workspace
--   3-finger swipe up/down      previous / next page
-- With settings.workspaces = "vertical" (item vertical-workspaces) it is the
-- other way round: up/down changes workspace, left/right turns the pages.
--
-- Both follow the fingers, and go back when let go before half way
-- (page_swipe.lua). On a workspace still on the dwindle layout, where there is
-- nothing to pull, the swipe moves the focus; Super + L switches its layout.
--
-- With the zoom feature on, a 3-finger tap (or click) hands the up/down swipe
-- to zoom.lua until it is used or 2 s have gone by.
return function(settings)
  local vertical = settings.workspaces == "vertical"
  local pages = require("hypr.dotfiles.page_swipe")(not vertical)

  hl.gesture({ fingers = 3, direction = "horizontal", action = vertical and pages or "workspace" })

  -- One gesture at a time can own the up/down swipe
  local up_down = vertical and "workspace" or pages
  local current = up_down
  hl.gesture({ fingers = 3, direction = "vertical", action = current })

  if settings.zoom_swipe then
    settings.zoom_swipe.on_mode = function(zooming)
      local wanted = zooming and settings.zoom_swipe.gesture or up_down
      if wanted == current then return end
      hl.gesture({ fingers = 3, direction = "vertical", action = "unset" })
      hl.gesture({ fingers = 3, direction = "vertical", action = wanted })
      current = wanted
    end
  end
end
