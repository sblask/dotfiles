-- Search without immediately jumping to the next result, without yanking: go
-- to the start of the word/selection, add it to the search history and turn on
-- the search highlight

local function search_word()
    -- nothing on whitespace or symbols (<cword> would take the next word)
    local char = vim.fn.strcharpart(vim.fn.getline("."), vim.fn.charcol(".") - 1, 1)
    if vim.fn.charclass(char) ~= 2 then -- 2: word character
        return
    end

    local pattern = [[\<]] .. vim.fn.expand("<cword>") .. [[\>]]
    vim.fn.setreg("/", pattern)
    vim.fn.search(pattern, "bc", vim.fn.line("."))

    vim.fn.histadd("/", pattern)
    vim.v.hlsearch = 1
end

-- current selection, literally (\V, only \ needs escaping)
local function search_selection()
    vim.cmd.normal({ args = { vim.keycode("<Esc>") }, bang = true })

    local from, to = vim.fn.getpos("'<"), vim.fn.getpos("'>")
    local lines = vim.fn.getregion(from, to, { type = vim.fn.visualmode() })

    -- escape each line before joining, as the \n between them must stay a newline
    local escaped_lines = vim.tbl_map(function(line)
        return vim.fn.escape(line, [[\]])
    end, lines)

    local pattern = [[\V]] .. table.concat(escaped_lines, [[\n]])
    vim.fn.setreg("/", pattern)
    vim.api.nvim_win_set_cursor(0, { from[2], from[3] - 1 })

    vim.fn.histadd("/", pattern)
    vim.v.hlsearch = 1
end

-- stylua: ignore start
vim.keymap.set("n", "*", search_word,      { desc = "Search word under cursor without jumping" })
vim.keymap.set("x", "*", search_selection, { desc = "Search selection without jumping" })
-- stylua: ignore end
