return {
  "aznhe21/actions-preview.nvim",
  opts = function()
    -- cmp-like UX: a small action dropdown anchored at the cursor with the
    -- diff shown in a side preview window (mirrors nvim-cmp's menu + docs pane).
    return {
      backend = { "telescope", "nui" },
      telescope = require("telescope.themes").get_cursor {
        sorting_strategy = "ascending",
        layout_strategy = "cursor",
        layout_config = {
          width = 0.7,
          height = 0.5,
          preview_width = 0.6, -- right-hand diff preview, like cmp's docs window
        },
      },
    }
  end,
}
