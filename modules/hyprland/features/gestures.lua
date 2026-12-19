-- Touchpad navigation on the scrolling layout (item scrolling-layout):
-- workspaces sit side by side and each workspace's windows are pages stacked
-- downwards (scrolling_columns.lua):
--   3-finger swipe left/right   previous / next workspace
--   3-finger swipe up/down      previous / next page
-- With settings.workspaces = "vertical" (item vertical-workspaces) it is the
-- other way round: up/down changes workspace, left/right turns the pages.
--
-- With the zoom feature on, a 3-finger tap (or click) just before an up/down
-- swipe makes it zoom instead (zoom.lua, through settings.zoom_swipe).
-- Hyprland can't hand a swipe back to its own gestures from a script, so that
-- swipe then goes one step (page or workspace) at a time; the left/right one,
-- and both without the zoom, follow the fingers. On a workspace still on the
-- dwindle layout, Super + L switches it to scrolling.
local STEP_SWIPE = 30   -- swipe distance that goes one step (as soon as it is reached)

return function(settings)
  local vertical = settings.workspaces == "vertical"
  hl.gesture({ fingers = 3, direction = "horizontal", action = vertical and "scroll_move" or "workspace" })

  local zoom = settings.zoom_swipe
  if not zoom then
    hl.gesture({ fingers = 3, direction = "vertical", action = vertical and "workspace" or "scroll_move" })
    return
  end

  local go = require("hypr.dotfiles.workspace_step")
  local function step(way)
    if vertical then
      go(way)
    else
      hl.dispatch(hl.dsp.focus({ direction = way > 0 and "d" or "u" }))
    end
  end

  local swipe = { zooming = false, total = 0, done = false }

  -- Go as soon as the swipe is long enough, fingers still down: waiting for
  -- them to lift added a noticeable delay. One step per swipe.
  local function maybe_step()
    if swipe.done or math.abs(swipe.total) < STEP_SWIPE then return end
    swipe.done = true
    -- Fingers up: what is below comes up, like scrolling a document
    step(swipe.total < 0 and 1 or -1)
  end
  hl.gesture({
    fingers = 3,
    direction = "vertical",
    action = {
      start = function(e)
        swipe.done = false
        swipe.zooming = zoom.start(e)
        swipe.total = swipe.zooming and 0 or e.delta.y
        if not swipe.zooming then maybe_step() end
      end,
      update = function(e)
        if swipe.zooming then
          zoom.update(e)
        else
          swipe.total = swipe.total + e.delta.y
          maybe_step()
        end
      end,
      finish = function()
        if swipe.zooming then zoom.finish() end
        swipe.zooming, swipe.total, swipe.done = false, 0, false
      end,
    },
  })
end
