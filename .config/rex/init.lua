-- Rex config. Rex's default shortcuts plus the overrides below.
--
-- Check:   rex config check
-- Apply:   rex config reload
-- Inspect: rex keymap
--
-- Keybind philosophy (see README): ctrl = AeroSpace (windows/workspaces),
-- cmd = inside the app. So in Rex, cmd+h/j/k/l moves between panes, the same
-- way ctrl+h/j/k/l moves between windows. Neovim splits use alt+h/j/k/l.
--
-- Note: AeroSpace grabs ctrl+h/j/k/l, ctrl+1..9, ctrl+s, ctrl+tab, ctrl+-/=,
-- ctrl+/ and ctrl+, globally, so Rex never sees those keys.

-- cmd+h/j/k/l: focus pane (mirrors ctrl+h/j/k/l in AeroSpace)
rex.bind("cmd+h", "pane.focus", { direction = "left", wrap = false })
rex.bind("cmd+j", "pane.focus", { direction = "down", wrap = false })
rex.bind("cmd+k", "pane.focus", { direction = "up", wrap = false })
rex.bind("cmd+l", "pane.focus", { direction = "right", wrap = false })

-- cmd+shift+h/j/k/l: move pane (mirrors ctrl+shift+h/j/k/l in AeroSpace)
rex.bind("cmd+shift+h", "pane.move", { direction = "left" })
rex.bind("cmd+shift+j", "pane.move", { direction = "down" })
rex.bind("cmd+shift+k", "pane.move", { direction = "up" })
rex.bind("cmd+shift+l", "pane.move", { direction = "right" })

-- cmd+r: resize mode (was "Refresh Sessions"). Esc or Enter leaves it.
-- Exclusive, so stray keys don't get typed into the terminal while resizing.
rex.mode("resize", { exclusive = true })
rex.bind("cmd+r", "client.mode.enter", { name = "resize" })

-- h/j/k/l move the divider 5%, shift+h/j/k/l 15%
rex.bind("resize/h", "pane.resize", { direction = "left" })
rex.bind("resize/j", "pane.resize", { direction = "down" })
rex.bind("resize/k", "pane.resize", { direction = "up" })
rex.bind("resize/l", "pane.resize", { direction = "right" })
rex.bind("resize/shift+h", "pane.resize", { direction = "left", amount = 15 })
rex.bind("resize/shift+j", "pane.resize", { direction = "down", amount = 15 })
rex.bind("resize/shift+k", "pane.resize", { direction = "up", amount = 15 })
rex.bind("resize/shift+l", "pane.resize", { direction = "right", amount = 15 })
rex.bind("resize/=", "pane.balance")
rex.bind("resize/escape", "client.mode.exit")
rex.bind("resize/enter", "client.mode.exit")

-- cmd+k was "Change Session…"; it now focuses up, so sessions move to cmd+s.
rex.bind("cmd+s", "session.switch")
