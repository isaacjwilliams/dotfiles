-- Rex shortcuts modelled on Neovim / LazyVim.
-- After editing: rex config check && rex config reload
--
-- Rex for Mac uses this file for every session it shows, including sessions
-- on remote hosts, so other machines don't need a copy.

-- From ~/Code/rex-utils
local tabs = require("rex-utils.tabs")
require("rex-utils.explain")

local directions = { h = "left", j = "down", k = "up", l = "right" }

---------------------------------------------------------------------------
-- Leader: Cmd+; then a key. Works everywhere, including inside Neovim,
-- because Cmd shortcuts never reach the terminal.
---------------------------------------------------------------------------

local function leader(keys, action, args)
  rex.bind("cmd+;>" .. keys, action, args)
end

for key, direction in pairs(directions) do
  leader(key, "pane.focus", { direction = direction })
  leader("shift+" .. key, "pane.move", { direction = direction }) -- like Ctrl-W H
end

-- Splits, as in LazyVim's <leader>| and <leader>-
leader("shift+\\", "pane.split", { direction = "right" })
leader("-", "pane.split", { direction = "down" })
leader("=", "pane.balance")
leader("w>d", "pane.close")
leader("w>m", "pane.zoom")
leader("w>t", "pane.move_to_tab")
leader("w>shift+t", "pane.move_to_new_tab") -- like Ctrl-W T

-- Quick switch
leader("space", "pane.go_to")          -- any pane, tab, or session
leader(",", "switch_tab")              -- tabs, by name (tabs.lua)
leader("`", "client.navigate.back")    -- the pane you were in before

-- Ask Claude about the selected text, like <leader>ce in Neovim.
-- s and l are for a small or large model.
leader("e>s", "explain_selection", { model = "sonnet" })
leader("e>l", "explain_selection", { model = "opus" })

-- Tabs
leader("t", "client.tab.new")
leader("]", "client.tab.next")
leader("[", "client.tab.previous")

---------------------------------------------------------------------------
-- Resize mode: Cmd+; r, then H/J/K/L (Shift for bigger steps).
-- Escape or Enter leaves.
---------------------------------------------------------------------------

rex.mode("resize", { exclusive = true })
leader("r", "client.mode.enter", { name = "resize" })
for key, direction in pairs(directions) do
  rex.bind("resize/" .. key, "pane.resize", { direction = direction })
  rex.bind("resize/shift+" .. key, "pane.resize", { direction = direction, amount = 15 })
end
rex.bind("resize/=", "pane.balance")
rex.bind("resize/enter", "client.mode.exit")
