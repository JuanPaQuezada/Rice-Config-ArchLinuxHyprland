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
vim.api.nvim_set_keymap(
    "n",
    "<leader>e",
    [[:lua require("lazy").load({ plugins = {"nvim-tree.lua"} }); vim.cmd("NvimTreeToggle")<CR>]],
    { noremap = true, silent = true }
)

-- Autocomando para abrir Nvim-tree automáticamente al abrir un directorio
vim.api.nvim_create_autocmd("VimEnter", {
    callback = function()
        local dir = vim.fn.expand("<afile>")
        if vim.fn.isdirectory(dir) == 1 then
            require("lazy").load({ plugins = { "nvim-tree.lua" } })
            vim.cmd("NvimTreeFocus")
        end
    end
})
