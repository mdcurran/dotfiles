-- Import a custom "Dracula" theme.
local theme = os.getenv("HOME") .. "/.config/rex/themes/dracula"

-- Add an action to apply the "Dracula" theme and "JetBrains Mono" font.
rex.action{
    name = "apply_appearance",
    title = "Apply Appearance",
    description = "Import the default appearance settings.",
    run = function()
        -- Set the theme to our custom "dracula" theme.
        rex.client.queue("client.theme.import", { path = theme })
        -- Set font to "JetBrains Mono" and size to 13.
        rex.client.queue("client.setting.terminal.typography.font", { value = "JetBrains Mono" })
        rex.client.queue("client.setting.terminal.typography.size", { value = 13 })
        -- Hide pane headers.
        rex.client.queue("client.setting.interface.panes.headers", { value = "hidden" })
        -- Pin terminal text to the bottom of each pane, so the last line sits
        -- at the same height in every pane.
        rex.client.queue("client.setting.developer.experimental.terminal_anchor", { value = "bottom" })
    end,
}

-- Clear screen and scrollback. Overrides Rex's default action on cmd+k which
-- opens the session picker.
rex.bind("cmd+k", "com.superlogical.terminal.clear")
-- Rebind the session picker from cmd+k.
rex.bind("shift+cmd+k", "session.switch")

-- Name new tabs "..." by default. Only applies to tabs opened with cmd+t.
rex.bind("cmd+t", function()
    rex.session.new_window{
        window_label = "...",
        layout = rex.layout.block{ flavor = "com.superlogical.terminal.shell" },
    }
    return true
end)

-- Define something like a key table for moving tabs. Assumes we won't have
-- more than 8 tabs open at once in a session. However if we do, and attempt to
-- move to something >8 - then just move that tab to the end.
local function move_tab(block_id, position)
    local block = rex.session.describe_block{ block_id = block_id }
    local view = rex.session.view{}
    local current = block and block.block.window_id
    if current == nil or view == nil then
        return false
    end

    local others = {}
    for _, window in ipairs(view.windows) do
        if window.window_id ~= current then
            others[#others + 1] = window.window_id
        end
    end
    rex.session.move_window{ window_id = current, before_window_id = others[position] }
    return true
end

for position = 1, 8 do
    rex.bind("ctrl+l>m>" .. position, function(ctx)
        return move_tab(ctx.block_id, position)
    end)
end
