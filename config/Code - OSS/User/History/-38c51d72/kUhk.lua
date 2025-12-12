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
        -- data.file = archivo o directorio que se abrió
        local dir_or_file = data.file
        local is_dir = vim.fn.isdirectory(dir_or_file) == 1

        -- si no hay argumento o es un directorio, abrir Nvim-Tree
        if dir_or_file == "" or is_dir then
            require("lazy").load({ plugins = { "nvim-tree.lua" } })
            vim.cmd("NvimTreeOpen")  -- abre el tree
            -- si es un archivo, mover cursor al buffer del archivo
            if not is_dir and dir_or_file ~= "" then
                vim.cmd("wincmd p")
            end
        end
    end
})

