return {
    'nvim-treesitter/nvim-treesitter',
    branch = 'main', -- the install()/indentexpr API below is main-branch only
    lazy = false,    -- main branch doesn't support lazy-loading
    build = ':TSUpdate',
    config = function()
        local langs = { "lua", "vim", "json", "python", "bash", "markdown", "markdown_inline" }
        require('nvim-treesitter').install(langs)

        -- FileType patterns need filetype names, not parser names (e.g. bash parser -> sh filetype)
        local filetypes = {}
        for _, lang in ipairs(langs) do
            vim.list_extend(filetypes, vim.treesitter.language.get_filetypes(lang))
        end

        vim.api.nvim_create_autocmd('FileType', {
            pattern = filetypes,
            callback = function()
                vim.treesitter.start()
                vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
            end,
        })
    end,
}
