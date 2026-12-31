-- ~/.config/nvim/lua/plugins/nord.lua
return {
  {
    "arcticicestudio/nord-vim",
    name = "nord",  -- 可选，给插件起个名字
    lazy = false,   -- 让主题在启动时加载
    priority = 1000, -- 高优先级确保主题先加载
    config = function()
      vim.cmd.colorscheme("nord")
    end,
  },
}
