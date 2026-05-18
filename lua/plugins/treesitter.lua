return {
  'nvim-treesitter/nvim-treesitter',
  lazy = false,
  build = ':TSUpdate',
  branch = "master",
  config = function()
    require("nvim-treesitter.configs").setup({
      highlight = { enable = true },
      ident = { enable = true }
    })
  end
}
