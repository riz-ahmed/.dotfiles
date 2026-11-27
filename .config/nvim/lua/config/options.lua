-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

vim.g.lazyvim_picker = "snacks"
vim.opt.colorcolumn = "150"

-- GitHub Copilot: don't use the macOS keychain for the token master key.
-- The copilot-language-server is spawned via Homebrew's ad-hoc-signed `node`,
-- so macOS re-prompts for the keychain password on every node upgrade. The
-- token itself is already stored unencrypted in ~/.config/github-copilot/auth.db.
vim.env.GH_COPILOT_AUTH_TOKEN_ENCRYPTION = "false"
-- vim.opt.scrolloff = 999
vim.cmd("highlight ColorColumn ctermbg=red guibg=red")

if vim.g.neovide then
  vim.o.guifont = "Iosevka NF:h16"
  vim.g.neovide_window_blurred = true
  vim.g.neovide_floating_shadow = true
  vim.g.neovide_opacity = 0.8
  vim.g.neovide_show_border = true
  vim.g.neovide_progress_bar_enabled = true
  vim.g.neovide_remember_window_size = true
  vim.g.neovide_input_macos_option_key_is_meta = "only_left"
end
