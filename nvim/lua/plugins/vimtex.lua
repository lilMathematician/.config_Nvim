return {
  'lervag/vimtex',
  lazy = false,
  -- tag = "v2.15",
  init = function()
    -- VinTex config
    vim.g.maplocalleader = ','
    vim.g.vimtex_view_method = 'zathura'
    vim.g.vimtex_compiler_method = 'latexmk'
    vim.g.vimtex_mappings_enabled = 1
    vim.g.vimtex_imaps_enabled = 1
    vim.g.vimtex_complete_enabled = 1
    vim.g.vimtex_quickfix_mode = 0
  end,
}
