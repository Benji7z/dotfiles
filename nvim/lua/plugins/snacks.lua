return {
        "folke/snacks.nvim",
        keys = {
                {
                        "<leader>tt",
                        function()
                                Snacks.terminal()
                        end,
                        desc = "Toggle Terminal",
                },
        },
        opts = {
                indent = {
                        enabled = true,
                        only_scope = true,
                },

                terminal = {
                        win = {
                                position = "bottom",
                                height = 12,
                                wo = {
                                        winbar = "",
                                },
                        },
                },

                notifier = {
                        enabled = false,
                },
        },
}
