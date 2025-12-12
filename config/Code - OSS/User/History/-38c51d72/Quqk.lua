--                                     ██
--                                    ░░
--  ███████   █████   ██████  ██    ██ ██ ██████████
-- ░░██░░░██ ██░░░██ ██░░░░██░██   ░██░██░░██░░██░░██
--  ░██  ░██░███████░██   ░██░░██ ░██ ░██ ░██ ░██ ░██
--  ░██  ░██░██░░░░ ░██   ░██ ░░████  ░██ ░██ ░██ ░██
--  ███  ░██░░██████░░██████   ░░██   ░██ ███ ░██ ░██
-- ░░░   ░░  ░░░░░░  ░░░░░░     ░░    ░░ ░░░  ░░  ░░
--
--  ▓▓▓▓▓▓▓▓▓▓
-- ░▓ author ▓ xero <x@xero.style>
-- ░▓ code   ▓ https://code.x-e.ro/dotfiles
-- ░▓ mirror ▓ https://git.io/.files
-- ░▓▓▓▓▓▓▓▓▓▓
-- ░░░░░░░░░░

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

-- =========================
-- Lazy.nvim setup
-- =========================
require("lazy").setup({
    -- Neo-tree para barra lateral
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons", -- iconos
            "MunifTanjim/nui.nvim",
        },
        config = function()
            require("neo-tree").setup({
                filesystem = {
                    filtered_items = {
                        hide_dotfiles = false, -- mostrar archivos ocultos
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
    },

    -- Aquí puedes agregar otros plugins
})

-- =========================
-- Keymaps
-- =========================
-- Abrir/cerrar barra lateral con <leader>e
vim.keymap.set('n', '<leader>e', function()
    require("neo-tree.command").execute({ toggle = true, dir = vim.loop.cwd() })
end, { noremap = true, silent = true })

-- =========================
-- Autocomandos
-- =========================
-- Abrir Neo-tree automáticamente si se abre un directorio
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local dir = vim.fn.expand("<afile>")
        if vim.fn.isdirectory(dir) == 1 then
            require("neo-tree.command").execute({ toggle = true, dir = dir })
        end
    end
})
