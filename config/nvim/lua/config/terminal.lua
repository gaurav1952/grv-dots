local M = {}

local terminal_buf = nil
local terminal_win = nil

function M.toggle()
    -- If the terminal window exists, close it.
    if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
        vim.api.nvim_win_close(terminal_win, true)
        terminal_win = nil
        return
    end

    -- Create a buffer if one doesn't exist.
    if not terminal_buf or not vim.api.nvim_buf_is_valid(terminal_buf) then
        terminal_buf = vim.api.nvim_create_buf(false, true)
    end

    -- Calculate floating window dimensions.
    local width = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines * 0.75)

    -- Center the window.
    local row = math.floor((vim.o.lines - height) / 2)
    local col = math.floor((vim.o.columns - width) / 2)

    -- Floating window configuration.
    local opts = {
        relative = "editor",
        width = width,
        height = height,
        row = row,
        col = col,
        style = "minimal",
        border = "rounded",
    }

    -- Open the floating window.
    terminal_win = vim.api.nvim_open_win(terminal_buf, true, opts)

    -- Start terminal if the buffer isn't already running one.
    if vim.bo[terminal_buf].buftype ~= "terminal" then
        vim.fn.termopen(vim.o.shell)
    end

    -- Enter terminal insert mode.
    vim.cmd("startinsert")
end

return M
