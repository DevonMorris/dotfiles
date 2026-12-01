local devo_lsp = require("devo.lsp")

local function switch_source_header()
 local clients = vim.lsp.get_clients({ bufnr = 0, name = 'clangd' })
 if #clients == 0 then
   vim.notify('No clangd client attached', vim.log.levels.WARN)
   return
 end
 local params = vim.lsp.util.make_text_document_params()
 clients[1]:request('textDocument/switchSourceHeader', params, function(err, result)
   if err then
     vim.notify('Error switching source/header: ' .. err.message, vim.log.levels.ERROR)
     return
   end
   if not result then
     vim.notify('Corresponding file not found', vim.log.levels.WARN)
     return
   end
   vim.cmd('edit ' .. vim.uri_to_fname(result))
 end)
end



local clangd_on_attach = function(client, bufnr)
    devo_lsp.on_attach(client, bufnr)
     vim.keymap.set('n', 'H', switch_source_header, {
       buffer = bufnr,
       silent = true,
       noremap = true,
       desc = 'Switch Source/Header (clangd)',
     })
end

return {
    on_attach = clangd_on_attach,
    capabilities = devo_lsp.capabilities,
    cmd = {
        "clangd",
        "--background-index",
        "--clang-tidy",
        "--completion-style=detailed",
        "--limit-references=10",
        "--limit-results=10",
        "--query-driver=/usr/sbin/gcc,/usr/sbin/g++",
    },
    -- for older versions of clangd
    -- cmd = {"clangd", "--background-index", "--completion-style=detailed", "--limit-results=10"},
    filetypes = { "c", "cpp", "objc", "objcpp", "cuda" },
}
