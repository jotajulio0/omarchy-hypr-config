-- Change the default Omarchy look'n'feel.

-- Opt another application in to Omarchy's standard transparency.
-- Find its class with: hyprctl clients
-- o.transparent_window("my-app")
-- o.transparent_window("my-app", "0.9 0.85") -- Custom active/inactive opacity.

-- https://wiki.hypr.land/Configuring/Basics/Variables/#general
-- hl.config({
--   general = {
--     -- No gaps between windows or borders.
--     gaps_in = 0,
--     gaps_out = 0,
--     border_size = 0,
--
--     -- Change to niri-like side-scrolling layout.
--     layout = "scrolling",
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#decoration
-- hl.config({
--   decoration = {
--     -- Use round window corners.
--     rounding = 8,
--
--     -- Dim unfocused windows (0.0 = no dim, 1.0 = fully dimmed).
--     dim_inactive = true,
--     dim_strength = 0.15,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#animations
-- hl.config({
--   animations = {
--     -- Disable all animations.
--     enabled = false,
--   },
-- })

-- https://wiki.hypr.land/Configuring/Basics/Variables/#layout
-- hl.config({
--   layout = {
--     -- Avoid overly wide single-window layouts on wide screens.
--     single_window_aspect_ratio = { 1, 1 },
--   },
-- })

-- https://wiki.hypr.land/Configuring/Layouts/Scrolling-Layout/
-- hl.config({
--   scrolling = {
--     -- See only one column per screen instead of two.
--     column_width = 0.97,
--   },
-- })

-- >>> omaland managed block >>>
-- Written by Omaland. Safe to hand-edit: Omaland re-reads this block
-- every time it opens, and only ever rewrites what's between the fences.
hl.config({
  decoration = {
    border_part_of_window = true,
    rounding = 0,
  },

  general = {
    border_size = 1,
    gaps_in = 1,
    gaps_out = 1,
  },
})
-- <<< omaland managed block <<<

local activeOpacity = 0.30
local inactiveOpacity = 0.10
local borderSize = 1

local function alphaHex(opacity)
  local value = math.max(0, math.min(1, opacity))
  return string.format("%02x", math.floor(value * 255 + 0.5))
end

local function themeColor()
  local home = os.getenv("HOME") or ""
  local stateHome = os.getenv("XDG_STATE_HOME")
  if not stateHome or stateHome == "" then
    stateHome = home .. "/.local/state"
  end

  local file = io.open(stateHome .. "/omarchy/current/theme/colors.toml", "r")
               or io.open(home .. "/.config/omarchy/current/theme/colors.toml", "r")

  if file then
    local content = file:read("*a")
    file:close()
    local hex = content:match('hyprland_active_border%s*=%s*"#?(%x%x%x%x%x%x)')
             or content:match('hyprland_active_border%s*=%s*"rgba?%((%x%x%x%x%x%x)')
             or content:match('accent%s*=%s*"#?(%x%x%x%x%x%x)')
    if hex then
      return hex
    end
  end
  return "ffffff"
end

local activeColor = "rgba(" .. themeColor() .. alphaHex(activeOpacity) .. ")"
local inactiveColor = "rgba(595959" .. alphaHex(inactiveOpacity) .. ")"

hl.config({
  general = {
    border_size = borderSize,
    col = {
      active_border = activeColor,
      inactive_border = inactiveColor,
    },
  },
  group = {
    col = {
      border_active = activeColor,
      border_inactive = inactiveColor,
      border_locked_active = activeColor,
      border_locked_inactive = inactiveColor,
    },
  },
})
