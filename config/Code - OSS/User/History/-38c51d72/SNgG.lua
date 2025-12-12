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
-- Autocomando para abrir Nvim-tree automáticamente al iniciar Neovim
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function(data)
        local file = data.file
        local is_dir = vim.fn.isdirectory(file) == 1

        -- Cargar Nvim-Tree si no está cargado
        require("lazy").load({ plugins = { "nvim-tree.lua" } })

        if is_dir or file == "" then
            -- Si es un directorio o no hay archivo, abrir normalmente
            vim.cmd("NvimTreeOpen")
        else
            -- Si es un archivo, abrir Nvim-Tree con raíz en el directorio del archivo
            require("nvim-tree.api").tree.open()
            require("nvim-tree.api").tree.change_root(vim.fn.fnamemodify(file, ":h"))
            -- Dejar cursor en el archivo
            vim.cmd("wincmd p")
        end
    end
})

