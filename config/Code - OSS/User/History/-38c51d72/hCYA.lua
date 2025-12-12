-- Cargar tus módulos
require("general")
require("ui")
require("commands")

-- Lazy plugins o tema
if vim.g.noplugins == nil then
    require("lazy-plugins")
else
    vim.cmd("source " .. vim.fn.stdpath("data") .. "/lazy/miasma.nvim/colors/miasma.lua")
end

-- =========================
-- Lazy.nvim setup
-- =========================
require("lazy").setup({
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        cmd = { "Neotree" }, -- Lazy load al usar un comando
        keys = {
            { "<leader>e", ":Neotree toggle<CR>", desc = "Toggle Neo-tree" }
        },
        config = function()
            require("neo-tree").setup({
                filesystem = {
                    filtered_items = {
                        hide_dotfiles = false,
                        hide_gitignored = true,
                    },
                    follow_current_file = true,
                },
                window = {
                    width = 30,
                    position = "left",
                },
            })
        end,
    },
})

-- =========================
-- Keymap (para Lua también)
-- =========================
vim.keymap.set('n', '<leader>e', function()
    vim.cmd("Neotree toggle")
end, { noremap = true, silent = true })

-- =========================
-- Abrir Neo-tree si abrimos un directorio
-- =========================
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local dir = vim.fn.expand("<afile>")
        if vim.fn.isdirectory(dir) == 1 then
            -- Cargar Neo-tree con Lazy si es necesario
            vim.cmd("Neotree reveal")
        end
    end,
})
