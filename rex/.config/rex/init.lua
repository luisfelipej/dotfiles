rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>d", "pane.split", { direction = "down" })
rex.bind("cmd+enter", "client.window.fullscreen.toggle")

-- ===== Migrated from tmux (~/.tmux.conf) =====
-- ctrl+a>ctrl+a, ctrl+a>v and ctrl+a>d (lines 82, 86, 87) are already bound
-- identically above; the existing lines were kept by decision.
-- Everything else in ~/.tmux.conf has no Rex counterpart (see migration report).

-- ===== Migrated from Herdr (~/.config/herdr/config.toml) =====
-- ctrl+a>d (split_horizontal, line 46) is already bound identically above;
-- the existing line was kept by decision.

-- ===== Migrated from Ghostty (~/.config/ghostty/config) =====
-- cmd+enter (toggle_fullscreen, line 29) is already bound identically above;
-- the existing line was kept by decision.

-- ===== Claude en tab nueva, en el mismo directorio del pane actual =====
rex.action{
  name  = "claude_tab",
  title = "New Claude Tab",
  keywords = "claude ai",
  run   = function(ctx, args)
    local cwd = nil
    local r = rex.block.call("com.superlogical.terminal", "pwd", { block_id = ctx.block_id })
    if r and r.pwd then
      cwd = r.pwd:gsub("^file://[^/]*", "")
    end
    local w, err = rex.session.new_window{
      layout = rex.layout.block{
        flavor  = "com.superlogical.terminal.shell",
        options = { cwd = cwd, initial_input = "claude\n" },
      },
    }
    if err ~= nil then error(err, 0) end
    return { window_id = w.window_id }
  end,
}

rex.bind("ctrl+a>c", "claude_tab")
