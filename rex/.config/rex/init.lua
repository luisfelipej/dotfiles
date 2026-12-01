-- tmux-style ctrl+a prefix on top of Rex's defaults.

-- Pressing the prefix twice sends a real ctrl+a (beginning of line in the shell).
rex.bind("ctrl+a>ctrl+a", "pane.send_key", { key = "ctrl+a" })
rex.bind("ctrl+a>v", "pane.split", { direction = "right" })
rex.bind("ctrl+a>d", "pane.split", { direction = "down" })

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
