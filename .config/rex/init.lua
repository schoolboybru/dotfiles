-- Migrated tmux prefix and pane bindings.
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>s", "pane.split", { direction = "down" })
rex.bind("ctrl+a>h", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>l", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>k", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>j", "pane.focus", { direction = "down" })

-- ctrl+a then r enters repeat mode; enter or escape leaves it.
rex.mode("repeat", { exclusive = true })
rex.bind("ctrl+a>r", "client.mode.enter", { name = "repeat" })
rex.bind("repeat/enter", "client.mode.exit")
rex.bind("repeat/escape", "client.mode.exit")

rex.bind("ctrl+a>shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("repeat/shift+h", "pane.resize", { amount = 5, direction = "left" })
rex.bind("ctrl+a>shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("repeat/shift+l", "pane.resize", { amount = 5, direction = "right" })
rex.bind("ctrl+a>shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("repeat/shift+k", "pane.resize", { amount = 5, direction = "up" })
rex.bind("ctrl+a>shift+j", "pane.resize", { amount = 5, direction = "down" })
rex.bind("repeat/shift+j", "pane.resize", { amount = 5, direction = "down" })

-- tmux default bindings (on the ctrl+a prefix). Keys your tmux.conf
-- overrides (s, l, L, r) keep the custom meaning above.

-- Windows (tabs)
rex.bind("ctrl+a>c", "client.tab.new")
rex.bind("ctrl+a>n", "client.tab.next")
rex.bind("ctrl+a>p", "client.tab.previous")
rex.bind("ctrl+a>,", "client.tab.rename")
rex.bind("ctrl+a>shift+7", "client.tab.close") -- &
rex.bind("ctrl+a>w", "session.switch")
for i = 1, 9 do -- base-index 1
  rex.bind("ctrl+a>" .. i, "client.tab.goto", { index = i })
end

-- Panes
rex.bind("ctrl+a>shift+5", "pane.split", { direction = "right" }) -- %
rex.bind("ctrl+a>shift+'", "pane.split", { direction = "down" }) -- "
rex.bind("ctrl+a>left", "pane.focus", { direction = "left" })
rex.bind("ctrl+a>right", "pane.focus", { direction = "right" })
rex.bind("ctrl+a>up", "pane.focus", { direction = "up" })
rex.bind("ctrl+a>down", "pane.focus", { direction = "down" })
rex.bind("ctrl+a>o", "pane.focus_next")
rex.bind("ctrl+a>;", "pane.focus_previous")
rex.bind("ctrl+a>z", "pane.zoom")
rex.bind("ctrl+a>x", "pane.close")
rex.bind("ctrl+a>shift+1", "pane.move_to_new_tab") -- !
rex.bind("ctrl+a>shift+[", "pane.move", { direction = "left" }) -- {
rex.bind("ctrl+a>shift+]", "pane.move", { direction = "right" }) -- }
rex.bind("ctrl+a>shift+e", "pane.balance")
rex.bind("ctrl+a>ctrl+left", "pane.resize", { direction = "left" })
rex.bind("ctrl+a>ctrl+right", "pane.resize", { direction = "right" })
rex.bind("ctrl+a>ctrl+up", "pane.resize", { direction = "up" })
rex.bind("ctrl+a>ctrl+down", "pane.resize", { direction = "down" })

-- Sessions
rex.bind("ctrl+a>shift+4", "session.rename") -- $
rex.bind("ctrl+a>shift+9", "session.previous") -- (
rex.bind("ctrl+a>shift+0", "session.next") -- )

-- Copy mode, paste, misc
rex.bind("ctrl+a>[", "pane.copy_mode.enter")
rex.bind("ctrl+a>]", "pane.paste")
rex.bind("ctrl+a>pageup", "client.scroll.page_up")
rex.bind("ctrl+a>f", "client.find.open")
rex.bind("ctrl+a>shift+;", "client.palette.toggle") -- :
rex.bind("ctrl+a>shift+/", "client.key_hints.show") -- ?
