return {
    {
        "nickjvandyke/opencode.nvim",
        config = function()
            local opencode_cmd = "opencode"
            ---@type snacks.terminal.Opts
            local terminal_opts = {
                win = {
                    position = "right",
                    enter = false,
                },
            }

            ---@type opencode.Opts
            vim.g.opencode_opts = {
                server = {
                    start = function()
                        require("snacks.terminal").open(opencode_cmd, terminal_opts)
                    end,
                },
            }

            vim.keymap.set({ "n", "x" }, "<leader>oa", function() require("opencode").ask("@this: ") end, {
                desc = "ask opencode"
            })
            vim.keymap.set({ "n", "x" }, "<leader>os", function() require("opencode").select() end, {
                desc = "select opencode"
            })
            vim.keymap.set({ "n", "x" }, "<leader>o", function() return require("opencode").operator("@this") end, {
                desc = "send range to opencode",
                expr = true,
            })
            vim.keymap.set("n", "<leader>oo", function() return require("opencode").operator("@this") .. "_" end, {
                desc = "send line to opencode",
                expr = true,
            })
            vim.keymap.set({ "n", "t" }, "<leader>ot", function()
                require("snacks.terminal").toggle(opencode_cmd, terminal_opts)
            end, {
                desc = "toggle opencode"
            })
        end,
    },
}
