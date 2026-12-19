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
local PAGE_SWIPE = 30   -- swipe distance that turns the page (as soon as it is reached)

return function(settings)
  hl.gesture({ fingers = 3, direction = "horizontal", action = "workspace" })

  local zoom = settings.zoom_swipe
  if not zoom then
    hl.gesture({ fingers = 3, direction = "vertical", action = "scroll_move" })
    return
  end

  local swipe = { zooming = false, total = 0, turned = false }

  -- Turn the page as soon as the swipe is long enough, fingers still down:
  -- waiting for them to lift added a noticeable delay. One page per swipe.
  local function maybe_turn()
    if swipe.turned or math.abs(swipe.total) < PAGE_SWIPE then return end
    swipe.turned = true
    -- Fingers up: the page below comes up, like scrolling a document
    hl.dispatch(hl.dsp.focus({ direction = swipe.total < 0 and "d" or "u" }))
  end
  hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
      start = function(e)
        swipe.turned = false
        swipe.zooming = zoom.start(e)
        swipe.total = swipe.zooming and 0 or e.delta.y
        if not swipe.zooming then maybe_turn() end
      end,
      update = function(e)
        if swipe.zooming then
          zoom.update(e)
        else
          swipe.total = swipe.total + e.delta.y
          maybe_turn()
        end
      end,
      finish = function()
        if swipe.zooming then zoom.finish() end
        swipe.zooming, swipe.total, swipe.turned = false, 0, false
      end,
    },
  })
end
