return {
  {
    "stevearc/conform.nvim",
    opts = {
      formatters_by_ft = {
        ["json"] = { "fixjson" },
        ["yaml"] = { "yamlfmt" },
        ["markdown"] = {"markdown-toc", "markdownlint-cli2", "markdownfmt"},
        ["_"] = { "trim_whitespace" },
      },
    },
  },
}
