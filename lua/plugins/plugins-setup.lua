local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable", -- latest stable release
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

local plugins = {
	"folke/tokyonight.nvim", -- 主题
	"nvim-lualine/lualine.nvim",  -- 状态栏
	"nvim-tree/nvim-tree.lua",  -- 文档树
	"nvim-tree/nvim-web-devicons", -- 文档树图标
	"christoomey/vim-tmux-navigator", -- 用ctl-hjkl来定位窗口
	{
		"nvim-treesitter/nvim-treesitter", -- 语法高亮  
		run = ':TSUpdate', -- 确保在安装后更新  
		config = function()
			require 'nvim-treesitter.install'.compilers = { "gcc" } -- 只使用gcc作为编译器  
		end,
	},
	"p00f/nvim-ts-rainbow", -- 配合treesitter，不同括号颜色区分
}
local opts = {} -- 注意要定义这个变量

require("lazy").setup(plugins, opts)
