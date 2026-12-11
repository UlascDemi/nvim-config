return {
  "saghen/blink.cmp",
  opts = function(_, opts)
    local default_sources = opts.sources.default -- LazyVim's normal list (lsp, path, snippets, buffer…)

    opts.sources.default = function()
      -- look at the character just before the cursor (the cursor itself can sit past the end of a comment)
      local row, col = unpack(vim.api.nvim_win_get_cursor(0))
      local ok, node = pcall(vim.treesitter.get_node, { pos = { row - 1, math.max(col - 1, 0) } })
      if ok and node then
        local kind = node:type()
        if kind:find("comment") then
          return {} -- in comments: no suggestions
        end
        if kind:find("string") then
          return { "path" } -- in strings: only file paths
        end
      end
      return default_sources -- everywhere else: normal suggestions
    end
  end,
}
