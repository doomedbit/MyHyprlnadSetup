require("variables")
-- require("hyprland.lib")
-- Basic binds
local icp = "noctalia msg "

local workspaceGroupSize = 10
local isfocused = false

function focus() 
  isfocused = not isfocused
  if isfocused then
    hl.config({
      general = {
        gaps_out = outer_gaps_focused,
      }
    })
  else
    hl.config({
      general = {
        gaps_out = outer_gaps,
      }
    })
  end
end

function workspace_in_group(i)
    local curr = hl.get_active_workspace().id
    local newVal = math.floor((curr - 1) / workspaceGroupSize) * workspaceGroupSize + i
    -- hl.notification.create({ text = "curr " .. curr .. " floor " .. math.floor(curr / 10) .. " new " .. newVal, duration = 5000 })
    return newVal
end

local mainMod = "SUPER" -- Sets "Windows" key as main modifier

-- require("keybinds")
-- Example binds, see https://wiki.hypr.land/Configuring/Basics/Binds/ for more

hl.bind(mainMod .. " + ALT + Space", hl.dsp.window.float({ action = "toggle" }), { description = "Window: Float/Tile" })
hl.bind(mainMod .. " + D", hl.dsp.window.fullscreen({ mode = "maximized", action = "toggle" }),
        { description = "Window: Maximize" })
hl.bind(mainMod .. " + SHIFT + D", focus)

hl.bind(mainMod .. " + F", hl.dsp.window.fullscreen({ mode = "fullscreen", action = "toggle" }),
        { description = "Window: Fullscreen" })
hl.bind(mainMod .. " + ALT + F", hl.dsp.window.fullscreen_state({ internal = 0, client = 3, action = "toggle" }),
        { description = "Window: Fullscreen spoof" })

local closeWindowBind = hl.bind(mainMod .. " + Q", hl.dsp.window.close())
-- closeWindowBind:set_enabled(false)

-- apps
hl.bind(mainMod .. " + X", hl.dsp.exec_cmd(textEditor), { description = "App: Text editor" })
hl.bind(mainMod .. " + RETURN", hl.dsp.exec_cmd(terminal))
hl.bind(mainMod .. " + SHIFT + RETURN", hl.dsp.exec_cmd("kitty --class float_kitty"))
hl.bind(mainMod .. " + E", hl.dsp.exec_cmd(fileManager))
hl.bind("CTRL + SUPER + V", hl.dsp.exec_cmd(volumeMixer), { description = "App: Volume mixer" })
hl.bind(mainMod .. " + W", hl.dsp.exec_cmd(browser))

hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(icp .. "panel-toggle aabidk20/yt-music:mini"), { description = "Shell: Toggle Launcher" })
-- hl.bind(mainMod .. " + SHIFT + M", hl.exec_cmd(icp .. "panel-toggle aabidk20/yt-music:mini"))
-- hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(music))

hl.bind(mainMod .. " + P", hl.dsp.window.pseudo())
hl.bind(mainMod .. " + J", hl.dsp.layout("togglesplit"))    -- dwindle only

-- Move focus with mainMod + arrow keys
hl.bind(mainMod .. " + left",  hl.dsp.focus({ direction = "left" }))
hl.bind(mainMod .. " + right", hl.dsp.focus({ direction = "right" }))
hl.bind(mainMod .. " + up",    hl.dsp.focus({ direction = "up" }))
hl.bind(mainMod .. " + down",  hl.dsp.focus({ direction = "down" }))

-- Switch workspaces with mainMod + [0-9]
-- Move active window to a workspace with mainMod + SHIFT + [0-9]
--##! Workspace
--# Switching
for i = 1, 10 do
    local key = i % 10 -- 10 maps to key 0
    hl.bind(mainMod .. " + " .. key,             hl.dsp.focus({ workspace = i}))
    hl.bind(mainMod .. " + SHIFT + " .. key,     hl.dsp.window.move({ workspace = i }))
end

for i = 1, 10 do
    local numberkey = { 10, 11, 12, 13, 14, 15, 16, 17, 18, 19 }
    hl.bind(mainMod .. " + code:" .. numberkey[i], function()
        hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
    end)
end
--# keypad numbers
for i = 1, 10 do
    local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
    hl.bind(mainMod .. " + code:" .. numpadkey[i], function()
        hl.dispatch(hl.dsp.focus({ workspace = workspace_in_group(i) }))
    end)
end

-- for i = 1, 10 do
--     local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
--     hl.bind(mainMod .. " + ALT + code:" .. numpadkey[i], function()
--     hl.dispatch(hl.dsp.window.move({ workspace = WorkspaceInGroup(i), follow = false }))
--     end)
-- end

for i = 1, 10 do
    hl.bind(mainMod .. " + ALT + " .. (i % 10), function()
        hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
    end, { description = "Window: Send to workspace " .. i })
end

for i = 1, 10 do
    local numpadkey = { 87, 88, 89, 83, 84, 85, 79, 80, 81, 90 }
    hl.bind(mainMod .. " + ALT + code:" .. numpadkey[i], function()
        hl.dispatch(hl.dsp.window.move({ workspace = workspace_in_group(i), follow = false }))
    end)
end

for i = 1, 4 do
    local key = { mainMod .. " + Page_Down", mainMod .. " + Page_Up" }
    local keycombos = { key[1], key[2], "CTRL + " .. key[1], "CTRL + " .. key[2] }
    local prefix = { "r+", "r-", "r+", "r-" }
    hl.bind(keycombos[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end

for i = 1, 4 do
    local key = { "CTRL + SUPER + ", "CTRL + SUPER + ALT + " }
    local keycombos = { key[1] .. "Right", key[1] .. "Left", key[2] .. "Right", key[2] .. "Left" }
    local prefix = { "r+", "r-", "m+", "m-" }
    hl.bind(keycombos[i], hl.dsp.focus({ workspace = prefix[i] .. "1" }))
end

for i = 1, 6 do
    local arrowkey = { "Left", "Right", "Up", "Down", "BracketLeft", "BracketRight" }
    local focusdir = { "l", "r", "u", "d", "l", "r" }
    hl.bind(mainMod .. " + " .. arrowkey[i], hl.dsp.focus({ direction = focusdir[i] }))
    end

for i = 1, 4 do
    local arrowkey = { "Left", "Right", "Up", "Down" }
    local focusdir = { "l", "r", "u", "d" }
    hl.bind(mainMod .. " + SHIFT + " .. arrowkey[i], hl.dsp.window.move({ direction = focusdir[i] }))
end

for i = 1, 4 do
    local key = { mainMod .. " + SHIFT + mouse_", mainMod .. " + ALT + mouse_" }
    local keycombos = { key[1] .. "down", key[1] .. "up", key[2] .. "down", key[2] .. "up" }
    local prefix = { "r-", "r+", "-", "+" }
    hl.bind(keycombos[i], hl.dsp.window.move({ workspace = prefix[i] .. "1" }))
end

for i = 1, 6 do
    local key = { mainMod .. " + ALT + Page_", mainMod .. " + SHIFT + Page_", "CTRL + SUPER + SHIFT + " }
    local keycombos = { key[1] .. "down", key[1] .. "up", key[2] .. "down", key[2] .. "up", key[3] .. "Right", key[3] .."Left" }
    local prefix = { "+", "-", "r+", "r-", "r+", "r-" }
    hl.bind(keycombos[i], hl.dsp.window.move({ workspace = prefix[i] .. "1" }))
end

--## Special
hl.bind(mainMod .. " + S", hl.dsp.workspace.toggle_special("special"), { description = "Workspace: Toggle scratchpad" })
hl.bind(mainMod .. " + T", hl.dsp.workspace.toggle_special("terms"), { description = "Workspace: Toggle scratchpad" })
hl.bind(mainMod .. " + mouse:275", hl.dsp.workspace.toggle_special("special"))
for i = 1, 4 do
    local key = { "BracketLeft", "BracketRight", "Up", "Down" }
    local prefix = { "-1", "+1", "r-5", "r+5" }
    hl.bind("CTRL + SUPER + " .. key[i], hl.dsp.focus({ workspace = prefix[i] }))
end
hl.bind(mainMod .. " + ALT + S",
  hl.dsp.window.move({ workspace = "special:special", follow = false, description = "Window: Send to scratchpad" }))


--# Window split ratio
hl.bind(mainMod .. " + Semicolon", hl.dsp.layout("splitratio -0.1"), { repeating = true })
hl.bind(mainMod .. " + Apostrophe", hl.dsp.layout("splitratio +0.1"), { repeating = true })
hl.bind("CTRL + SUPER + Backslash", hl.dsp.window.resize({ x = 640, y = 480, "exact" }))

-- Scroll through existing workspaces with mainMod + scroll
hl.bind(mainMod .. " + mouse_down", hl.dsp.focus({ workspace = "e+1" }))
hl.bind(mainMod .. " + mouse_up",   hl.dsp.focus({ workspace = "e-1" }))

-- Move/resize windows with mainMod + LMB/RMB and dragging
hl.bind(mainMod .. " + mouse:272", hl.dsp.window.drag(),   { mouse = true })
hl.bind(mainMod .. " + mouse:273", hl.dsp.window.resize(), { mouse = true })

-- Laptop multimedia keys forvolume and LCD brightness
hl.bind("XF86AudioRaiseVolume", hl.dsp.exec_cmd("wpctl set-volume -l 1 @DEFAULT_AUDIO_SINK@ 5%+"), { locked = true, repeating = true })
hl.bind("XF86AudioLowerVolume", hl.dsp.exec_cmd("wpctl set-volume @DEFAULT_AUDIO_SINK@ 5%-"),      { locked = true, repeating = true })
hl.bind("XF86AudioMute",        hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"),     { locked = true, repeating = true })
hl.bind("XF86AudioMicMute",     hl.dsp.exec_cmd("wpctl set-mute @DEFAULT_AUDIO_SOURCE@ toggle"),   { locked = true, repeating = true })
hl.bind("XF86MonBrightnessUp",  hl.dsp.exec_cmd(icp .. "brightness-up current"),                  { locked = true, repeating = true })
hl.bind("XF86MonBrightnessDown",hl.dsp.exec_cmd(icp .. "brightness-down current"),                  { locked = true, repeating = true })

-- Requires playerctl
hl.bind("XF86AudioNext",  hl.dsp.exec_cmd("playerctl next"),       { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPlay",  hl.dsp.exec_cmd("playerctl play-pause"), { locked = true })
hl.bind("XF86AudioPrev",  hl.dsp.exec_cmd("playerctl previous"),   { locked = true })



-- SHELL
hl.bind(mainMod .. " + A", hl.dsp.exec_cmd(icp .. "panel-toggle launcher"), { description = "Shell: Toggle Launcher" })
hl.bind(mainMod .. " + V", hl.dsp.exec_cmd(icp .. "panel-toggle clipboard"), { description = "Shell: Toggle Clipboard" })
hl.bind(mainMod .. " + O", hl.dsp.exec_cmd(icp .. "panel-toggle control-center home"), { description = "Shell: Toggle Control Center" })
hl.bind("Print", hl.dsp.exec_cmd(icp .. "screenshot-fullscreen"), { description = "Shell: Toggle Control Center" })
hl.bind(mainMod .. " + SHIFT + S", hl.dsp.exec_cmd(icp .. "screenshot-region"), { description = "Shell: Toggle Control Center" })
hl.bind("CTRL + ALT + Delete", hl.dsp.exec_cmd(icp .. "panel-toggle session"), { description = "Shell: Toggle Launcher" })
hl.bind(mainMod .. " + CTRL + T", hl.dsp.exec_cmd(icp .. "panel-toggle wallpaper"), { description = "Shell: Toggle Launcher" })
hl.bind(mainMod .. " + CTRL + Y", hl.dsp.exec_cmd(icp .. "panel-toggle noctalia/wallhaven:browser"), { description = "Shell: Toggle Launcher" })
hl.bind(mainMod .. " + M", hl.dsp.exec_cmd(icp .. "panel-toggle control-center media"))
hl.bind("CTRL + SHIFT + ESCAPE", hl.dsp.exec_cmd(icp .. "panel-toggle control-center system "))
hl.bind(mainMod .. " + N", hl.dsp.exec_cmd(icp .. "panel-toggle control-center notifications"))
hl.bind(mainMod .. " + L", hl.dsp.exec_cmd(icp .. "session lock"))
hl.bind(mainMod .. " + B", hl.dsp.exec_cmd(icp .. "dock-toggle"))
hl.bind(mainMod .. " + Z", hl.dsp.exec_cmd(icp .. "bar-toggle"))
-- UTILS
--
hl.bind(mainMod .. " + C", hl.dsp.exec_cmd(icp .. "caffeine-toggle"));
hl.bind(mainMod .. " + I", hl.dsp.exec_cmd(icp .. "settings-toggle"))

--##! Media
hl.bind(mainMod .. " + SHIFT + N", hl.dsp.exec_cmd(icp .. "media next"), { locked = true, description = "Misc: Next track" })
hl.bind("XF86AudioNext", hl.dsp.exec_cmd(icp .. "media next"), { locked = true })
hl.bind("XF86AudioPrev", hl.dsp.exec_cmd(icp .. "media previous"), { locked = true })
hl.bind(mainMod .. " + SHIFT + ALT + mouse:275", hl.dsp.exec_cmd(icp .. "media previous"))
hl.bind(mainMod .. " + SHIFT + ALT + mouse:276", hl.dsp.exec_cmd(icp .. "media next"))
hl.bind(mainMod .. " + SHIFT + B", hl.dsp.exec_cmd(icp .. "media previous"),
        { locked = true, description = "Misc: Previous track" })
hl.bind(mainMod .. " + SHIFT + P", hl.dsp.exec_cmd(icp .. "media toggle"),
        { locked = true, description = "Misc: Play/pausemedia" })
hl.bind("XF86AudioPlay", hl.dsp.exec_cmd(icp .. "media toggle"), { locked = true })
hl.bind("XF86AudioPause", hl.dsp.exec_cmd(icp .. "media toggle"), { locked = true })
hl.bind("XF86AudioMute", hl.dsp.exec_cmd(icp .. "volume muteOutput"), { locked = true })
hl.bind(mainMod .. " + SHIFT + M", hl.dsp.exec_cmd(icp .. "volume muteOutput"),
        { locked = true, description = "Misc: Toggle mute" })
hl.bind("ALT + XF86AudioMute", hl.dsp.exec_cmd(icp .. "volume muteInput"), { locked = true })
hl.bind("XF86AudioMicMute", hl.dsp.exec_cmd(icp .. "volume muteInput"), { locked = true })
hl.bind(mainMod .. " + ALT + M", hl.dsp.exec_cmd(icp .. "volume muteInput"),
        { locked = true, description = "Misc: Toggle mic" })

