--                                     ██
--                                    ░░
--  ███████   █████   ██████  ██    ██ ██ ██████████
-- ░░██░░░██ ██░░░██ ██░░░░██░██   ░██░██░░██░░██░░██
--  ░██  ░██░███████░██   ░██░░██ ░██ ░██ ░██ ░██ ░██
--  ░██  ░██░██░░░░ ░██   ░██ ░░████  ░██ ░██ ░██ ░██
--  ███  ░██░░██████░░██████   ░░██   ░██ ███ ░██ ░██
-- ░░░   ░░  ░░░░░░  ░░░░░░     ░░    ░░ ░░░  ░░  ░░

-- Cargar módulos propios
require("general")
require("ui")
require("commands")

-- Lazy plugins o tema
if vim.g.noplugins == nil then
    require("lazy-plugins")
else
    vim.cmd("source " .. vim.fn.stdpath("data") .. "/lazy/miasma.nvim/colors/miasma.lua")
end

-- Configuración de Lazy.nvim
require("lazy").setup({
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
        cmd = {"Neotree", "NeoTreeToggle", "NeoTreeFocus"}, -- <-- cargar solo al usar estos comandos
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
        end
    }
})

-- Keymap para abrir/cerrar Neo-tree
vim.api.nvim_set_keymap('n', '<leader>e', [[:lua require("lazy").load({ plugins = {"neo-tree.nvim"} }); vim.cmd("NeoTreeToggle")<CR>]], { noremap = true, silent = true })

-- Autocomando para abrir Neo-tree automáticamente al abrir un directorio
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local dir = vim.fn.expand("<afile>")
        if vim.fn.isdirectory(dir) == 1 then
            -- cargar el plugin antes de ejecutar el comando
            require("lazy").load({ plugins = { "neo-tree.nvim" } })
            vim.cmd("NeoTreeFocus")
        end
    end,
})

vim.api.nvim_set_keymap(
    "n",
    "<leader>e",
    [[:lua require("lazy").load({ plugins = {"nvim-tree.lua"} }); vim.cmd("NvimTreeToggle")<CR>]],
    { noremap = true, silent = true }
)

vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local dir = vim.fn.expand("<afile>")
        if vim.fn.isdirectory(dir) == 1 then
            require("lazy").load({ plugins = { "nvim-tree.lua" } })
            vim.cmd("NvimTreeFocus")
        end
    end
})
