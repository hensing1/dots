return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    filesystem = {
      window = {
        mappings = {
          ["R"] = "set_root",
          ["."] = "toggle_hidden",
        }
      }
    }
  }
}
