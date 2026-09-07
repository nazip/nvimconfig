return {
  "mistweaverco/kulala.nvim",
  version = "5.3.3",
  -- submodules = false заставит lazy.nvim проигнорировать сломанный модуль `fmt`
  submodules = false, 
  config = function()
    require("kulala").setup({
      display_mode = "split",
      default_mappings = false,
      contenttypes = {
          ["text/plain"] = {
              ft = "text",
              -- formatter = {}, -- отключаем любые внешние утилиты
              formatter = { "jq", "." },
          },
          ["application/json"] = {
              ft = "json",
              formatter = { "jq", "." },
              -- pathresolver = require("kulala.parser.jsonpath").parse,
          },
          ["application/xml"] = {
              ft = "xml",
              formatter = { "xmllint", "--format", "-" },
              pathresolver = { "xmllint", "--xpath", "{{path}}", "-" },
          },
          ["text/html"] = {
              ft = "html",
              formatter = { "xmllint", "--format", "--html", "-" },
              pathresolver = {},
          },
      },
    })
  end
}


