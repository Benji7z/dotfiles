-- plugins/disable-suggestions.lua
return {
        {
                "saghen/blink.cmp",
                opts = {
                        completion = {
                                ghost_text = { enabled = false },
                        },
                },
        },
}
