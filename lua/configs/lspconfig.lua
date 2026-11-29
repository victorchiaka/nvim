require("nvchad.configs.lspconfig").defaults()

local servers = {
  "html",
  "cssls",
  "lua_ls",
  "emmet_ls",
  "ts_ls",
  "tailwindcss",
  "gopls",
  "svelte",
  "prismals",
  "vue_ls",
}

local mason_reg = require "mason-registry"
local vue_ls_path = mason_reg.get_package("vue-language-server"):get_install_path()
  .. "/node_modules/@vue/language-server"

vim.lsp.config("ts_ls", {
  init_options = {
    plugins = {
      {
        name = "@vue/typescript-plugin",
        location = vue_ls_path,
        languages = { "vue" },
        configNamespace = "typescript",
      },
    },
  },
  filetypes = {
    "javascript",
    "javascriptreact",
    "javascript.jsx",
    "typescript",
    "typescriptreact",
    "typescript.tsx",
    "vue",
  },
})

vim.lsp.enable(servers)

require "configs.diagnostics"

-- read :h vim.lsp.config for changing options of lsp servers
