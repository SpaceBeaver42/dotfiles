require('mini.deps').setup()
-- `now()` | `later()` for a safe two-stage startup
local add, now, later = MiniDeps.add, MiniDeps.now, MiniDeps.later

-- Safely execute immediately
now(function()
    add({
        source = "rockyzhang24/arctic.nvim",
        -- Supply dependencies near target plugin
        depends = { "rktjmp/lush.nvim" },
    })
    vim.o.termguicolors = true
    vim.cmd('colorscheme arctic')
end)

now(function() require('mini.notify').setup() end)
now(function() require('mini.icons').setup() end)
now(function() require('mini.tabline').setup() end)
now(function() require('mini.statusline').setup() end)

-- LAZYDEV, completion, snippet

now(function() add({ source = "folke/lazydev.nvim" }) end)
now(function() require('mini.completion').setup() end)
now(function() require('mini.snippets').setup() end)

--[[
--COMPLETION
  force_twostep = '<C-Space>',
  force_fallback = '<A-Space>',

  -- Scroll info/signature window down/up. When overriding, check for
  -- conflicts with built-in keys for popup menu (like `<C-u>`/`<C-o>`
  -- for 'completefunc'/'omnifunc' source function; or `<C-n>`/`<C-p>`).
  scroll_down = '<C-f>',
  scroll_up = '<C-b>',
--]] --

-- Safely execute later
later(function() require('mini.ai').setup() end)
later(function() require('mini.comment').setup() end)
later(function() require('mini.pick').setup() end)
later(function() require('mini.surround').setup() end)

now(function()
    -- Use other plugins with `add()`. It ensures plugin is available in current
    -- session (installs if absent)
    add({
        source = 'neovim/nvim-lspconfig',
        -- Supply dependencies near target plugin
        depends = { 'williamboman/mason.nvim' },
    })
    require('mason').setup()
end)


later(function()
    add({
        source = 'nvim-treesitter/nvim-treesitter',
        -- Use 'master' while monitoring updates in 'main'
        checkout = 'master',
        monitor = 'main',
        -- Perform action after every checkout
        hooks = { post_checkout = function() vim.cmd('TSUpdate') end },
    })
    -- Possible to immediately execute code which depends on the added plugin
    require('nvim-treesitter.configs').setup({
        auto_install = false,
        ignore_install = {},
        ensure_installed = { 'lua', 'vimdoc', 'python' },
        sync_install = false,
    })
end)


-- TODO : migrate to other file --> 0.11 added cool stuff
-- https://neovim.io/doc/user/lsp.html#lsp-config
-- AWESOME 
later(function()
    vim.lsp.config('lua_ls', {
        settings = {
            Lua = {
                telemetry = { enable = false },
                diagnostics = {
                    disable = { "missing-fields" },
                }
            }
        }

    })
    vim.lsp.enable('lua_ls')
    require('lazydev').setup()
end)
