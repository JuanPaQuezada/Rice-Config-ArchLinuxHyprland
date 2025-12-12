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
-- Autocomando para abrir Nvim-Tree solo al abrir un archivo
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        local file = vim.fn.expand("<afile>")
        if file == "" or vim.fn.isdirectory(file) == 1 then
            return
        end

        -- Cargar Nvim-Tree si no está cargado
        require("lazy").load({ plugins = { "nvim-tree.lua" } })

        local api = require("nvim-tree.api")
        local dir = vim.fn.fnamemodify(file, ":h")

        -- Abrir Nvim-Tree con raíz en el directorio del archivo
        api.tree.open()
        api.tree.change_root(dir)

        -- Seleccionar el archivo dentro del árbol
        api.tree.find_file(file)

        -- Limitar visualización a solo 2 niveles de subcarpetas
        local function collapse_nodes(path, depth, max_depth)
            if depth > max_depth then
                return
            end
            local nodes = api.tree.get_nodes(path)
            for _, node in ipairs(nodes) do
                if node.nodes and #node.nodes > 0 then
                    if depth == max_depth then
                        api.node.collapse(node)
                    else
                        collapse_nodes(node, depth + 1, max_depth)
                    end
                end
            end
        end

        collapse_nodes(dir, 1, 2)

        -- Dejar cursor en el buffer
        vim.cmd("wincmd p")
    end
})

