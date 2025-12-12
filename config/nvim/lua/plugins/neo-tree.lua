return {
  "nvim-neo-tree/neo-tree.nvim",
  branch = "v3.x",
  dependencies = {
    "nvim-lua/plenary.nvim",
    "nvim-tree/nvim-web-devicons", -- opcional, para iconos bonitos
    "MunifTanjim/nui.nvim",
  },
  config = function()
    require("neo-tree").setup()
  end,
}
