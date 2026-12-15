-- copy to system clipboard
vim.keymap.set({"n", "v"}, "<leader>y", '"+y', { desc = "Copy to system clipboard" })
vim.keymap.set("n", "<leader>Y", '"+Y', { desc = "Copy line to system clipboard" })

-- paste from system clipboard
vim.keymap.set({"n", "v"}, "<leader>p", '"+p', { desc = "Paste from system clipboard" })
vim.keymap.set({"n", "v"}, "<leader>P", '"+P', { desc = "Paste before from system clipboard" })

-- find file
vim.keymap.set("n", "<leader>ff", function() Snacks.picker.files() end, {
    desc = "find file"
})

-- find all
vim.keymap.set("n", "<leader>fa", function()
    Snacks.picker.files({ hidden = true })
end, {
    desc = "find all"
})

-- find grep
vim.keymap.set("n", "<leader>fg", function() Snacks.picker.grep() end, {
    desc = "find grep"
})

-- find buffer
vim.keymap.set("n", "<leader>fb", function() Snacks.picker.buffers() end, {
    desc = "find buffer"
})

-- find help
vim.keymap.set("n", "<leader>fh", function() Snacks.picker.help() end, {
    desc = "find help"
})

-- keymaps explorer
vim.keymap.set("n", "<leader>fk", function() Snacks.picker.keymaps() end, {
    desc = "find keymaps"
})

-- open dashboard
vim.keymap.set("n", "<leader>dd", function() vim.cmd("Dashboard") end, {
    desc = "open dashboard"
})

-- toggle relative line numbers
vim.keymap.set("n", "<leader>ll", require("config.statuscolumn").toggle, {
    desc = "toggle relative line numbers"
})

local multicursor_ns = vim.api.nvim_create_namespace("nvim.multicursor")
vim.keymap.set("n", "<leader>mc", function()
    vim.api.nvim_buf_clear_namespace(0, multicursor_ns, 0, -1)
end, { desc = "clear multiple cursors" })

-- next diagnostic
vim.keymap.set("n", "[j", function() vim.diagnostic.jump({ count = 1, float = true }) end, {
    desc = "go to next diagnostic"
})

-- previous diagnostic
vim.keymap.set("n", "[k", function() vim.diagnostic.jump({ count = -1, float = true }) end, {
    desc = "go to previous diagnostic"
})


-- lsp keymap
local group_lsp = vim.api.nvim_create_augroup('UserLspConfig', {})
vim.api.nvim_create_autocmd("LspAttach", {
    group = group_lsp,
    callback = function()
        -- lazy git
        vim.keymap.set("n", "<leader>gg", "<cmd>LazyGit<cr>", {
            silent = true,
            desc = "lazy git"
        })

        -- hover
        vim.keymap.set("n", "K", vim.lsp.buf.hover, {
            desc = "hover"
        })

        -- signature help (changed from <C-k> to avoid conflict with smart-splits)
        vim.keymap.set("n", "<leader>k", vim.lsp.buf.signature_help, {
            desc = "signature help"
        })

        -- rename
        vim.keymap.set("n", "<space>rn", vim.lsp.buf.rename, {
            desc = "rename"
        })

        -- code actions
        vim.keymap.set({ "n", "v" }, "<space>ca", vim.lsp.buf.code_action, {
            desc = "code actions"
        })

        -- go declaration
        vim.keymap.set("n", "gD", vim.lsp.buf.declaration, {
            desc = "go declaration"
        })

        -- go definition
        vim.keymap.set("n", "gd", vim.lsp.buf.definition, {
            desc = "go definition"
        })

        -- go implementation
        vim.keymap.set("n", "gi", vim.lsp.buf.implementation, {
            desc = "go implementation"
        })

        -- go references
        vim.keymap.set("n", "gr", vim.lsp.buf.references, {
            desc = "go references"
        })

        -- type definitions
        vim.keymap.set("n", "<space>D", vim.lsp.buf.type_definition, {
            desc = "type definitions"
        })

        -- lsp format
        vim.keymap.set("n", "<space>lf", function()
            require("conform").format({ async = true })
        end, {
            desc = "lsp format"
        })

        -- lsp inlay hint toggle
        vim.keymap.set("n", "<space>li", function()
            vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled())
        end, {
            desc = "lsp inlay hint toggle"
        })

        -- lsp diagnostic toggle
        vim.keymap.set("n", "<space>ld", function()
            vim.diagnostic.enable(not vim.diagnostic.is_enabled())
            require("lualine").refresh()
        end, {
            desc = "lsp diagnostic toggle"
        })
    end,
})

