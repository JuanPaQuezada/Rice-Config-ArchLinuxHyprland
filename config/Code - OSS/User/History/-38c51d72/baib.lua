-- Cargar módulos propios
require("general")
require("ui")
require("commands")

vim.g.python3_host_prog = os.getenv("HOME") .. "/.venvs/nvim/bin/python"
vim.o.wrap = true
vim.o.linebreak = true
vim.opt.matchpairs:append({ "<:>" })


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
        },
        {
            "windwp/nvim-autopairs",
            event = "InsertEnter",
            config = function()
                local npairs = require("nvim-autopairs")
                npairs.setup({
                    check_ts = true, -- si usas treesitter
                    disable_filetype = { "TelescopePrompt", "vim" },
                })

                -- Regla personalizada: al escribir < se completa <:>
                local Rule = require("nvim-autopairs.rule")
                npairs.add_rules({
                    Rule("<", ":>")
                        :with_pair(function(opts)
                            -- evita que se inserte si ya hay un ":" delante
                            return opts.line:sub(opts.col, opts.col) ~= ":"
                        end)
                })
            end
        }
    }
})

-- Keymap para abrir/cerrar Nvim-tree
-- Autocomando para abrir Nvim-tree automáticamente al iniciar Neovim
-- Autocomando para abrir Nvim-Tree solo al abrir un archivo
vim.api.nvim_create_autocmd("BufReadPost", {
    callback = function()
        local file = vim.fn.expand("<afile>")  -- archivo abierto
        if file == "" or vim.fn.isdirectory(file) == 1 then
            return  -- si no es un archivo, no hacemos nada
        end

        -- Cargar Nvim-Tree si no está cargado
        require("lazy").load({ plugins = { "nvim-tree.lua" } })

        local api = require("nvim-tree.api")

        -- Abrir Nvim-Tree
        api.tree.open()

        -- Seleccionar el archivo en el árbol (sin cambiar la raíz)
        api.tree.find_file(file)

        -- Dejar el cursor en el buffer del archivo
        vim.cmd("wincmd p")
    end
})
