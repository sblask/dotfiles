vim.api.nvim_create_user_command("LspInfo", "checkhealth vim.lsp", {
    desc = "Show LSP Info",
})

local function open_lsp_log(_)
    vim.cmd.edit(vim.lsp.log.get_filename())
end

vim.api.nvim_create_user_command("LspLog", open_lsp_log, {
    desc = "Show LSP log",
})
