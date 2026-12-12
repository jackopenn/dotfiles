-- Matches Rex's Merino theme, which uses GitHub's Primer palette
-- (merino-light = github_light_default, merino-dark = github_dark_default)
return {
    "projekt0n/github-nvim-theme",
    name = "github-theme",
    lazy = false,
    priority = 1000,
    config = function()
        require("github-theme").setup({})
        vim.cmd("colorscheme github_light_default")
    end,
}
