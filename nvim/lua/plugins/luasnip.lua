return {
  {
    "L3MON4D3/LuaSnip",
    build = (function()
      if vim.fn.has 'win32' == 1 or vim.fn.executable 'make' == 0 then
        return
      end
      return 'make install_jsregexp'
    end)(),
    dependencies = {
      "rafamadriz/friendly-snippets", -- Repositorio de snippets
    },
    config = function()
      local luasnip = require("luasnip")

      -- Configuración general
      luasnip.config.set_config({
        history = true,
        updateevents = "TextChanged,TextChangedI",
        enable_autosnippets = true,
      })

      -- Carga de snippets VSCode-style (friendly-snippets)
      require("luasnip.loaders.from_vscode").lazy_load()

      -- Carga personalizada (si tienes tus snippets en ~/.config/nvim/LuaSnip)
      require("luasnip.loaders.from_lua").lazy_load({ paths = "~/.config/nvim/LuaSnip" })

      -- Mapeos básicos para navegación por nodos de snippets
      vim.keymap.set({ "i", "s" }, "<C-l>", function()
        if luasnip.expand_or_jumpable() then
          luasnip.expand_or_jump()
        end
      end, { silent = true })

      vim.keymap.set({ "i", "s" }, "<C-h>", function()
        if luasnip.locally_jumpable(-1) then
          luasnip.jump(-1)
        end
      end, { silent = true })
    end,
  },
}
