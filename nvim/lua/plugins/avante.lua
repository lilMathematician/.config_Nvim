return {
  'yetone/avante.nvim',
  build = 'make BUILD_FROM_SOURCE=true',
  event = 'VeryLazy',
  version = false, -- Never set this value to "*"! Never!
  ---@module 'avante'
  ---@type avante.Config
  opts = {
    -- add any opts here
    -- for example
    provider = 'openrouter_gpt',
    providers = {
      claude = {
        endpoint = os.getenv 'AVANTE_ANTHROPIC_ENDPOINT' or 'https://api.anthropic.com',
        -- model = "claude-sonnet-4-20250514",
        model = 'claude-3-7-sonnet-20250219',
        timeout = 30000, -- Timeout in milliseconds
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 20480,
        },
      },
      openai = {
        endpoint = os.getenv 'AVANTE_OPENAI_ENDPOINT' or 'https://api.openai.com/v1',
        model = 'gpt-4o',
        timeout = 30000, -- Timeout in milliseconds
        extra_request_body = {
          temperature = 0.75,
          max_tokens = 20480,
        },
      },
      deepseek = {
        __inherited_from = 'openai',
        endpoint = os.getenv 'AVANTE_DEEPSEEK_ENDPOINT' or 'https://api.deepseek.com',
        model = 'deepseek-chat',
        api_key = vim.env.DEEPSEEK_API_KEY,
        timeout = 30000,
        extra_request_body = {
          temperature = 0.7,
          max_tokens = 4096,
          top_p = 1,
          stop = nil,
        },
      },
      -- Comentado por complicaciones de ejecucion
      -- Errores:
      --  - problemas con la autenticacion
      --  - problemas para encontrar el endpointcorrecto
      --
      -- openrouter_gpt = {
      --   __inherited_from = 'openai',
      --   disable_tools = true,
      --   endpoint = 'https://openrouter.ai/api/v1',
      --   model = 'deepseek/deepseek-chat-v3-0324:free',
      --   headers = {
      --     Authorization = 'Bearer' .. vim.env.OPENROUTER_API_KEY,
      --   },
      --   extra_request_body = {
      --     temperature = 0.7,
      --     max_tokens = 2048,
      --   },
      -- },
      -- openrouter_code = {
      --   __inherited_from = 'openai',
      --   endpoint = 'https://openrouter.ai/api/v1',
      --   model = 'deepseek-ai/deepseek-coder',
      --   api_key = 'OPENROUTER_API_KEY',
      --   extra_request_body = {
      --     temperature = 0.7,
      --     max_tokens = 2048,
      --   },
      -- },
    },
  },
  dependencies = {
    'nvim-lua/plenary.nvim',
    'MunifTanjim/nui.nvim',
    --- The below dependencies are optional,
    'echasnovski/mini.pick', -- for file_selector provider mini.pick
    'nvim-telescope/telescope.nvim', -- for file_selector provider telescope
    'hrsh7th/nvim-cmp', -- autocompletion for avante commands and mentions
    'ibhagwan/fzf-lua', -- for file_selector provider fzf
    'stevearc/dressing.nvim', -- for input provider dressing
    'folke/snacks.nvim', -- for input provider snacks
    'nvim-tree/nvim-web-devicons', -- or echasnovski/mini.icons
    'zbirenbaum/copilot.lua', -- for providers='copilot'
    {
      -- support for image pasting
      'HakonHarnes/img-clip.nvim',
      event = 'VeryLazy',
      opts = {
        -- recommended settings
        default = {
          embed_image_as_base64 = false,
          prompt_for_file_name = false,
          drag_and_drop = {
            insert_mode = true,
          },
          -- required for Windows users
          use_absolute_path = true,
        },
      },
    },
    {
      -- Make sure to set this up properly if you have lazy=true
      'MeanderingProgrammer/render-markdown.nvim',
      opts = {
        file_types = { 'markdown', 'Avante' },
      },
      ft = { 'markdown', 'Avante' },
    },
  },
}
