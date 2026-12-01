vim.api.nvim_create_autocmd('FileType', {
  pattern = { '<filetype>' },
  callback = function() vim.treesitter.start() end,
})

vim.api.nvim_create_autocmd("BufEnter", {
  callback = function()
    vim.opt.formatoptions:remove({ "c", "r", "o" })
  end,
})

vim.api.nvim_create_autocmd("FileType", {
  -- pattern = { "cpp", "hpp" },
  callback = function()
    vim.opt.shiftwidth = 4
    vim.opt.tabstop = 4
    vim.opt.expandtab = true
  end,
})

vim.api.nvim_create_autocmd("BufReadPost", {
  pattern = "*",
  callback = function()
    local mark = vim.api.nvim_buf_get_mark(0, '"')
    local lcount = vim.api.nvim_buf_line_count(0)
    if mark[1] > 0 and mark[1] <= lcount then
      pcall(vim.api.nvim_win_set_cursor, 0, mark)
    end
  end,
})

-- Preserve the exact view (scroll position, cursor, folds offset) when switching buffers
local view_group = vim.api.nvim_create_augroup("PreserveBufferView", { clear = true })
vim.api.nvim_create_autocmd("BufLeave", {
  group = view_group,
  callback = function(args)
    if vim.bo[args.buf].buftype == "" then
      vim.b[args.buf].saved_view = vim.fn.winsaveview()
    end
  end,
})
vim.api.nvim_create_autocmd("BufEnter", {
  group = view_group,
  callback = function(args)
    local view = vim.b[args.buf].saved_view
    if view and vim.bo[args.buf].buftype == "" and not vim.wo.diff then
      vim.fn.winrestview(view)
      vim.b[args.buf].saved_view = nil
    end
  end,
})

vim.api.nvim_create_autocmd("LspAttach", {
  callback = function(args)
    local client = vim.lsp.get_client_by_id(args.data.client_id)
    if client and client:supports_method("textDocument/inlayHint") then
      vim.lsp.inlay_hint.enable(true, { bufnr = args.buf })
    end
  end,
})
