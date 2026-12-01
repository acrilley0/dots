require("config.lazy")
require("config.keymaps")
require("config.options")
require("config.autocmds")

vim.lsp.config("clangd", {
 cmd = { "clangd", "--fallback-style={BasedOnStyle: LLVM, IndentWidth: 4}" },
  init_options = {
    fallbackFlags = { "-std=c++23" },
  },
})
vim.lsp.enable({"clangd"})

vim.cmd("color rose-pine-moon")
vim.api.nvim_set_hl(0, 'LineNr', { fg = '#eb6f92' , bold = true })
vim.api.nvim_set_hl(0, 'LineNrAbove', { fg = '#bababa' , bold = true })
vim.api.nvim_set_hl(0, 'LineNrBelow', { fg = '#bababa' , bold = true })

vim.api.nvim_set_hl(0, "Normal", { bg = "black" })
-- Keeps the transparency settings of the terminal
-- vim.api.nvim_set_hl(0, "Normal", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalFloat", { bg = "none" })
-- vim.api.nvim_set_hl(0, "NormalNC", { bg = "none" }) -- Non-current windows
-- vim.api.nvim_set_hl(0, "SignColumn", { bg = "none" })

vim.diagnostic.config({ virtual_text = true })

-- Keeps the transparency of the window when changing colorscheme while in neovim
local group = vim.api.nvim_create_augroup("TransparentBg", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", {
  group = group,
  pattern = "*",
  callback = function()
    vim.api.nvim_set_hl(0, "Normal", { bg = "NONE", ctermbg = "NONE" })
    vim.api.nvim_set_hl(0, "NormalNC", { bg = "NONE", ctermbg = "NONE" })
    vim.api.nvim_set_hl(0, "NonText", { bg = "NONE", ctermbg = "NONE" })
    vim.api.nvim_set_hl(0, "SignColumn", { bg = "NONE", ctermbg = "NONE" })
  end,
})
