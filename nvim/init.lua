require('bootstrap')
-- with lazy manager => set vim global config before plugins
require('options')
require('deps')
-- require('keymaps')
-- require('loader')

--[[
Vim and lua qwirks

vim.g cannot be modified directly.
do this instead
create an intermediate Lua table and change this:
```
    local temp_table = vim.g.some_global_variable
    temp_table.key2 = 400
    vim.g.some_global_variable = temp_table
    vim.print(vim.g.some_global_variable)
    --> { key1 = "value", key2 = 400 }

```
]] --


-- Diagnostic feedback (optional, for debugging)
vim.diagnostic.config({
    virtual_text = true,
    signs = true,
    update_in_insert = false,
})
vim.api.nvim_create_user_command("Hello", function() print("hello bro") end, {})
