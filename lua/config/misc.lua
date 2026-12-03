vim.opt.wrap = false
vim.o.shiftwidth = 4
vim.o.tabstop = 4
vim.o.showtabline = 2
vim.opt.relativenumber = true
vim.opt.number = true
vim.opt.cursorline = false
vim.opt.showmode = true
vim.opt.clipboard = 'unnamedplus'

vim.opt.splitright = true
vim.opt.splitbelow = true

if vim.g.neovide then
	vim.o.guifont = "DepartureMono Nerd Font Mono"
	vim.g.neovide_pixel_geometry = "RGBH"
	vim.g.neovide_pixel_geometry = "RGBH"
	vim.g.neovide_window_blurred = true
	vim.g.neovide_hide_mouse_when_typing = false
	vim.g.neovide_theme = 'auto'
	vim.g.neovide_refresh_rate = 60
	vim.g.neovide_confirm_quit = true
	vim.g.neovide_fullscreen = true
	-- vim.g.neovide_cursor_vfx_mode = "pixiedust"
	vim.g.neovide_cursor_vfx_mode = "wireframe"
end
