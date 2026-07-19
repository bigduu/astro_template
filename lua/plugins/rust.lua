-- Extends the astrocommunity rust pack (rustaceanvim).
--
-- rustaceanvim launches rust-analyzer itself, so AstroLSP's `mappings` table
-- (where the global <Leader>la lives) never attaches in Rust buffers. We must
-- therefore set the code-action key buffer-locally inside `on_attach` here.
-- It still calls actions-preview.nvim, so Rust gets the same Telescope +
-- diff-preview UI as every other language.
---@type LazySpec
return {
  "mrcjkb/rustaceanvim",
  opts = function(_, opts)
    opts.server = opts.server or {}
    local prev_on_attach = opts.server.on_attach
    opts.server.on_attach = function(client, bufnr)
      if prev_on_attach then prev_on_attach(client, bufnr) end

      -- same code-action UI as every other language
      vim.keymap.set("n", "<Leader>la", function() require("actions-preview").code_actions() end, {
        buffer = bufnr,
        silent = true,
        desc = "LSP code action",
      })

      -- Rust-only extras with no generic LSP equivalent
      local rustlsp = function(lhs, action, desc)
        vim.keymap.set("n", lhs, function() vim.cmd.RustLsp(action) end, {
          buffer = bufnr,
          silent = true,
          desc = desc,
        })
      end
      rustlsp("<Leader>lR", "explainError", "Explain error (Rust)")
      rustlsp("<Leader>lD", "renderDiagnostic", "Render diagnostic (Rust)")
    end
  end,
}
