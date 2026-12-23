-- Additions to the built-in multicursor (:help multicursor):
--  - <leader>a  align all cursors to the same column by inserting spaces
--  - a sign (highlight group MulticursorSign) on every line with a cursor
-- Diff colours replace the colours of MCursor and MCursorVisual, so
-- vim/plugins.vim adds an underline to both.

local multicursor_ns = vim.api.nvim_create_namespace("nvim.multicursor")
local sign_ns = vim.api.nvim_create_namespace("multicursor_signs")

local function has_multi_cursors()
    return #vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, { limit = 1 }) > 0
end

-- Align the cursors in columns: the first cursor of every line to the same
-- column, then the second cursor of every line and so on
local function align()
    -- run once, at the main cursor: the mapping is replayed at every cursor
    if vim.v.cascading or not has_multi_cursors() then
        return
    end
    -- track the main cursor with its cursor, or a temporary one
    local cursor = vim.api.nvim_win_get_cursor(0)
    local main_row, main_col = cursor[1] - 1, cursor[2]
    local existing = vim.api.nvim_buf_get_extmarks(
        0,
        multicursor_ns,
        { main_row, main_col },
        { main_row, main_col },
        {}
    )[1]
    local main = existing and existing[1]
        or vim.api.nvim_buf_set_extmark(0, multicursor_ns, main_row, main_col, {})
    local by_line = {}
    for _, mark in ipairs(vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, {})) do
        by_line[mark[2]] = by_line[mark[2]] or {}
        table.insert(by_line[mark[2]], mark[1])
    end
    local passes = 0
    for _, ids in pairs(by_line) do
        passes = math.max(passes, #ids)
    end
    for pass = 1, passes do
        local targets = {}
        local width = 0
        for row, ids in pairs(by_line) do
            if ids[pass] then
                local col = vim.api.nvim_buf_get_extmark_by_id(0, multicursor_ns, ids[pass], {})[2]
                local line = vim.api.nvim_buf_get_lines(0, row, row + 1, false)[1]
                local display = vim.fn.strdisplaywidth(line:sub(1, col))
                targets[row] = { col = col, display = display }
                width = math.max(width, display)
            end
        end
        for row, target in pairs(targets) do
            local spaces = string.rep(" ", width - target.display)
            vim.api.nvim_buf_set_text(0, row, target.col, row, target.col, { spaces })
        end
    end
    local pos = vim.api.nvim_buf_get_extmark_by_id(0, multicursor_ns, main, {})
    if not existing then
        vim.api.nvim_buf_del_extmark(0, multicursor_ns, main)
    end
    vim.api.nvim_win_set_cursor(0, { pos[1] + 1, pos[2] })
end

vim.keymap.set("n", "<leader>a", align, { desc = "Multicursor: align cursors" })

-- Once Neovim waits for input: after a command is replayed at all cursors, and
-- also after Q, zq, CTRL-L, ..., which trigger no other event
vim.api.nvim_create_autocmd("SafeState", {
    group = vim.api.nvim_create_augroup("multicursor", {}),
    callback = function()
        vim.api.nvim_buf_clear_namespace(0, sign_ns, 0, -1)
        for _, mark in ipairs(vim.api.nvim_buf_get_extmarks(0, multicursor_ns, 0, -1, {})) do
            local sign = { sign_text = "𝙸", sign_hl_group = "MulticursorSign" }
            vim.api.nvim_buf_set_extmark(0, sign_ns, mark[2], 0, sign)
        end
    end,
})
