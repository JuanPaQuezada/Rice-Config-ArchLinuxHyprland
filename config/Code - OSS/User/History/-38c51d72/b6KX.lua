-- Cargar módulos propios
require("general")
require("ui")
require("commands")

vim.g.python3_host_prog = os.getenv("HOME") .. "/.venvs/nvim/bin/python"
vim.o.wrap = true
vim.o.linebreak = true

-- Lazy plugins o tema
if vim.g.noplugins == nil then
    require("lazy-plugins")
else
    vim.cmd("source " .. vim.fn.stdpath("data") .. "/lazy/miasma.nvim/colors/miasma.lua")
end

-- Lazy.nvim setup con Nvim-tree
require("lazy").setup({
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = {
            "nvim-tree/nvim-web-devicons",
        },
        cmd = {"NvimTreeToggle", "NvimTreeFocus"},
        config = function()
            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_netrw = true,
                update_cwd = true,
                view = {
                    width = 30,
                    side = "left",
                    preserve_window_proportions = true,
                },
                actions = {
                    open_file = {
                        quit_on_open = false,
                        window_picker = { enable = false },
                    },
                },
            })
        end
    }
})

-- Keymap para abrir/cerrar Nvim-tree
-- Configuración moderna de Nvim-Tree con lazy.nvim
require("lazy").setup({
    {
        "nvim-tree/nvim-tree.lua",
        dependencies = "nvim-tree/nvim-web-devicons",
        config = function()
            local api = require("nvim-tree.api")

            require("nvim-tree").setup({
                disable_netrw = true,
                hijack_netrw = true,
                update_cwd = true,
                renderer = {
                    root_folder_modifier = ":t", -- muestra solo el nombre de la carpeta raíz
                },
                view = {
                    width = 30,
                    side = "left",
                    preserve_window_proportions = true,
                },
                update_focused_file = {
                    enable = true,
                    update_root = true,
                },
                actions = {
                    open_file = {
                        quit_on_open = false,
                        window_picker = { enable = false },
                    },
                },
            })

            -- Autocomando: abrir Nvim-Tree solo cuando abres un archivo
            vim.api.nvim_create_autocmd("BufReadPost", {
                callback = function()
                    local file = vim.fn.expand("<afile>")
                    if file == "" or vim.fn.isdirectory(file) == 1 then
                        return
                    end

                    -- Abrir Nvim-Tree
                    api.tree.open()
                    api.tree.change_root(vim.fn.fnamemodify(file, ":h"))
                    api.tree.find_file(file)

                    -- Mantener el cursor en el archivo
                    vim.cmd("wincmd p")
                end
            })

            -- Keymap opcional para toggle
            vim.keymap.set("n", "<leader>e", function()
                require("lazy").load({ plugins = { "nvim-tree.lua" } })
                api.tree.toggle()
            end, { noremap = true, silent = true })
        end
    }
})

