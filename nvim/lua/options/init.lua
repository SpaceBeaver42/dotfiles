local opt = vim.opt
-- Appearance
opt.number = true
opt.relativenumber = true
opt.cursorline = true
opt.showmode = false     -- Hide mode (use statusline plugins later)
opt.termguicolors = true -- Enable 24-bit RGB colors

-- Indentation
opt.tabstop = 4
opt.shiftwidth = 4
opt.expandtab = true  -- Use spaces instead of tabs
opt.autoindent = true -- Copy indent from current line

-- Search
opt.ignorecase = true -- Case-insensitive search
opt.smartcase = true  -- Case-sensitive if uppercase used
opt.hlsearch = true   -- Highlight search results
opt.incsearch = true  -- Incremental search

-- Performance
opt.updatetime = 300 -- Faster updates (default 4000ms)
opt.timeoutlen = 500 -- Time for key sequences

-- Misc
opt.wrap = false      -- Disable line wrapping
opt.scrolloff = 8     -- Keep 8 lines above/below cursor
opt.sidescrolloff = 8 -- Keep 8 columns left/right
opt.mouse = "a"       -- Enable mouse support
opt.undofile = true   -- Persistent undo
opt.swapfile = false  -- Disable swap files

opt.hidden = false    -- buffers are not hidden
