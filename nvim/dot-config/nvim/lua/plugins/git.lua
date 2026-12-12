return {
    {
        "tpope/vim-fugitive"
    },
    {
        "lewis6991/gitsigns.nvim",
        lazy = false, -- keep signs on from startup; `keys` alone would lazy-load it
        opts = {},
        keys = {
            { "<leader>gp", "<cmd>Gitsigns preview_hunk<cr>", desc = "Preview git hunk" },
        },
    }
}
