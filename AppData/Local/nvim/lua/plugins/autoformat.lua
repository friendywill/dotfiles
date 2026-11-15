return { -- Autoformat
  "stevearc/conform.nvim",
  opts = {
    default_format_opts = {
      timeout_ms = 3000,
      async = false,
      quiet = false,
      lsp_format = "fallback",
    },
    formatters_by_ft = {
      lua = { "stylua" },
      python = { "isort", "autopep8", "black", "docformatter" },
      typescript = { "prettierd" },
      html = { "prettierd" },
      yaml = { "yamlfmt" },
      toml = { "taplo" },
      kotlin = { "ktfmt", "ktlint" },
      json = { "jq" },
      markdown = { "markdown-toc", "markdownlint-cli2" },
      sql = { "sql_formatter" },
      dockerfile = { "dockerfmt" },
      _ = { "trim_whitespace" },
    },
    formatters = {
      injected = { options = { ignore_errors = true } },
      sql_formatter = {
        prepend_args = { "--language", "postgresql" }, -- Change dialect as needed
      },
      isort = {
        command = "isort",
        args = {
          "-",
        },
      },
    },
  },
}
