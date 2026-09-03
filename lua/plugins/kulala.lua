return {
	"mistweaverco/kulala.nvim",
	-- tag = "v5.3.4",
	-- tag = "v6.15.3",
	tag = "v6.21.0",
	keys = {
		{ "<leader>Rs", desc = "Send request" },
		{ "<leader>Ra", desc = "Send all requests" },
		{ "<leader>Rb", desc = "Open scratchpad" },
	},
	ft = { "http", "rest" },
	config = function(_, opts)
		require("kulala").setup(opts)
	end,
	opts = {
		global_keymaps = true,
		global_keymaps_prefix = "<leader>R",
		additional_curl_options = { "--insecure" },
		kulala_keymaps_prefix = "",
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
	},
}
