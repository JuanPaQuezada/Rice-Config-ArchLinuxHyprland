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
-- Sobrescribir la acción de Old Files
dashboard.section.oldfiles.opts.on_submit = function(file)
    -- Abrir el archivo seleccionado
    vim.cmd("edit " .. file)

    -- Cargar Nvim-Tree si no está cargado
    require("lazy").load({ plugins = { "nvim-tree.lua" } })

    -- Abrir Nvim-Tree con la raíz en el directorio del archivo
    require("nvim-tree.api").tree.toggle({ focus = true, find_file = true })

    -- Esto asegura que la raíz es el directorio del archivo
    require("nvim-tree.api").tree.change_root(vim.fn.fnamemodify(file, ":h"))

    -- Dejar el cursor en el archivo
    vim.cmd("wincmd p")
end

