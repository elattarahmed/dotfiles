-- Touchpad navigation on the scrolling layout (item scrolling-layout), where
-- workspaces sit side by side and each workspace's windows are pages stacked
-- downwards (scrolling_columns.lua):
--   3-finger swipe left/right   previous / next workspace
--   3-finger swipe up/down      previous / next page
-- With the zoom feature on, a 3-finger tap (or click) just before the swipe
-- makes it zoom instead (zoom.lua, through settings.zoom_swipe). Hyprland can
-- only move the strip a whole page at a time from a script, so that swipe
-- turns pages; without the zoom it follows the fingers (Hyprland's own
-- scroll_move). On a workspace still on the dwindle layout, Super + L
-- switches it to scrolling.
local PAGE_SWIPE = 40   -- swipe distance that turns the page

return function(settings)
  hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

  local zoom = settings.zoom_swipe
  if not zoom then
    hl.gesture({ fingers = 3, direction = "vertical", action = "scroll_move" })
    return
  end

  local swipe = { zooming = false, total = 0 }
  hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
      start = function(e)
        swipe.zooming = zoom.start(e)
        swipe.total = swipe.zooming and 0 or e.delta.y
      end,
      update = function(e)
        if swipe.zooming then zoom.update(e) else swipe.total = swipe.total + e.delta.y end
      end,
      finish = function()
        if swipe.zooming then
          zoom.finish()
        elseif math.abs(swipe.total) >= PAGE_SWIPE then
          -- Fingers up: the page below comes up, like scrolling a document
          hl.dispatch(hl.dsp.focus({ direction = swipe.total < 0 and "d" or "u" }))
        end
        swipe.zooming, swipe.total = false, 0
      end,
    },
  })
end
