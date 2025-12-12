return {
    "neovim/nvim-lspconfig",
    dependencies = {
        "folke/neodev.nvim",
        "b0o/schemastore.nvim",
        "williamboman/mason-lspconfig.nvim",
        "https://git.sr.ht/~whynothugo/lsp_lines.nvim",
        "ravibrock/spellwarn.nvim",
    },
    event = { "BufReadPre", "BufNewFile" },
    config = function()
        -- Plugins de soporte
        require("neodev").setup({})
        require("lsp_lines").setup()
        require("spellwarn").setup()

        local lspconfig = require("lspconfig")
        local remaps = require("plugins.lsp.remaps")
        local icons = require("utils.icons")

        local presentCmpNvimLsp, cmp_lsp = pcall(require, "cmp_nvim_lsp")
        local presentLspSignature, lsp_signature = pcall(require, "lsp_signature")

        vim.lsp.set_log_level("error") -- 'trace', 'debug', 'info', 'warn', 'error'

        -- Función de attach para todos los servidores
        local function on_attach(client, bufnr)
            remaps.set_default_on_buffer(client, bufnr)

            if presentLspSignature then
                lsp_signature.on_attach({ floating_window = false, timer_interval = 500 })
            end
        end

        -- Signos de diagnóstico
        local signs = {
            { name = "DiagnosticSignError", text = icons.diagnostics.error },
            { name = "DiagnosticSignWarn",  text = icons.diagnostics.warning },
            { name = "DiagnosticSignHint",  text = icons.diagnostics.hint },
            { name = "DiagnosticSignInfo",  text = icons.diagnostics.information },
        }
        for _, sign in ipairs(signs) do
            vim.fn.sign_define(sign.name, { texthl = sign.name, text = sign.text, numhl = "" })
        end

        -- Config global de diagnósticos y flotantes
        local config = {
            virtual_text = false,
            virtual_lines = false,
            signs = { active = signs },
            update_in_insert = true,
            underline = true,
            severity_sort = true,
            float = {
                focus = false,
                focusable = false,
                style = "minimal",
                border = "shadow",
                source = "always",
                header = "",
                prefix = "",
            },
            flags = {
                debounce_text_changes = 200,
            },
        }
        lspconfig.util.default_config = vim.tbl_deep_extend('force', lspconfig.util.default_config, config)
        vim.diagnostic.config(config)

        local border = { border = "shadow" }
        vim.lsp.handlers["textDocument/signatureHelp"] = vim.lsp.with(vim.lsp.handlers.hover, border)
        vim.lsp.handlers["textDocument/hover"] = vim.lsp.with(vim.lsp.handlers.hover, border)

        local capabilities
        if presentCmpNvimLsp then
            capabilities = cmp_lsp.default_capabilities(vim.lsp.protocol.make_client_capabilities())
        else
            capabilities = vim.lsp.protocol.make_client_capabilities()
        end

        -- Configuración de servidores
        local servers = {
            bashls = require("plugins.lsp.servers.bashls")(on_attach),
            cssls = require("plugins.lsp.servers.cssls")(on_attach),
            dockerls = {},
            html = {},
            jsonls = {},
            lua_ls = require("plugins.lsp.servers.luals")(on_attach),
            intelephense = require("plugins.lsp.servers.phpls")(on_attach),
            pylsp = {},
            rust_analyzer = {},
            tailwindcss = require("plugins.lsp.servers.tailwindcss")(on_attach),
            terraformls = {},
            tflint = {},
            tsserver = require("plugins.lsp.servers.tsserver")(on_attach),
            yamlls = {},
        }

        local default_lsp_config = {
            on_attach = on_attach,
            capabilities = capabilities,
            flags = {
                debounce_text_changes = 200,
                allow_incremental_sync = true,
            },
        }

        -- Configuración de Mason
        local mason_servers = {
            "bashls",
            "tsserver",
            "lua_ls",
            "cssls",
            "eslint",
            "jsonls",
            "tailwindcss",
            "yamlls",
            "html",
            "intelephense",
            "pylsp",
            "rust_analyzer",
        }

        local present_mason, mason = pcall(require, "mason-lspconfig")
        if present_mason then
            mason.setup({ ensure_installed = mason_servers })
        end

        -- Configurar cada servidor con lspconfig
        for server_name, server_config in pairs(servers) do
            local merged_config = vim.tbl_deep_extend("force", default_lsp_config, server_config)
            lspconfig[server_name].setup(merged_config)

            -- Config especial para Rust
            if server_name == "rust_analyzer" then
                local present_rust_tools, rust_tools = pcall(require, "rust-tools")
                if present_rust_tools then
                    rust_tools.setup({ server = merged_config })
                end
            end
        end
    end
}
