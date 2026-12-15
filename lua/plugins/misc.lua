return {
    {
        "mistricky/codesnap.nvim",
        version = "^2",
        event = "BufEnter",
        opts = {
            show_line_number = true,
            snapshot_config = {
                window = {
                    margin = { x = 0, y = 0 },
                },
            },
        },
    },
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        keys = {
            {
                "<leader>-",
                function() Snacks.explorer() end,
                desc = "Open file explorer at current file",
            },
            {
                "<leader>cw",
                function() Snacks.explorer({ cwd = vim.fn.getcwd() }) end,
                desc = "Open file explorer in current working directory",
            },
            {
                "<leader>tt",
                function() Snacks.terminal.toggle() end,
                desc = "Toggle terminal",
            },
        },
        opts = {
            input = {
                enabled = true, -- Enhances `ask()`
            },
            explorer = {
                enabled = true,
            },
            terminal = {
                enabled = true,
            },
            picker = {
                enabled = true, -- Enhances `select()`
                ui_select = true,
                sources = {
                    files = { exclude = { "node_modules", "target" } },
                    grep  = { exclude = { "node_modules", "target" } },
                    keymaps = { layout = { preset = "vertical" } },
                },
                actions = {
                    opencode_send = function(picker) ---@param picker snacks.Picker
                        local items = vim.tbl_map(function(item) ---@param item snacks.picker.Item
                            return item.file
                                and require("opencode").format({ path = item.file, from = item.pos, to = item.end_pos })
                                or item.text
                        end, picker:selected({ fallback = true }))

                        require("opencode").prompt(table.concat(items, ", ") .. " ")
                    end,
                },
                win = {
                    input = {
                        keys = {
                            ["<a-a>"] = {
                                "opencode_send",
                                mode = { "n", "i" },
                            },
                            ["<a-h>"] = false, -- unblock smart-splits resize_left
                        },
                    },
                    list = {
                        keys = {
                            ["<a-h>"] = false, -- unblock smart-splits resize_left
                        },
                    },
                },
            },
        },
    },
}
