-- MASON, LSP-CONFIG, and Diagramming for Data Engineering
return {
	{
		"williamboman/mason.nvim",
		config = function()
			require("mason").setup()
		end,
	},
	{
		"williamboman/mason-lspconfig.nvim",
		dependencies = { "williamboman/mason.nvim" },
		config = function()
			require("mason-lspconfig").setup({
				ensure_installed = {
					-- Core Data & Scripting
					"pyright",     -- Python (type checking, PySpark, Airflow, Dagster)
					"ruff",        -- Python (fast linting & formatting)
					"sqlls",       -- SQL (or swap for "sqls" / "postgres_lsp")
					"bashls",      -- Bash / Shell scripts

					-- Infrastructure, Orchestration & Config
					"terraformls", -- Terraform / OpenTofu
					"dockerls",    -- Dockerfiles
					"docker_compose_language_service", -- docker-compose.yml
					"yamlls",      -- YAML (Airflow, dbt, K8s, CI/CD)
					"jsonls",      -- JSON (schemas, Spark/Kafka configs)

					-- Neovim Config
					"lua_ls",      -- Lua
				},
			})
		end,
	},
	{
		"neovim/nvim-lspconfig",
		dependencies = {
			"williamboman/mason-lspconfig.nvim",
			"hrsh7th/cmp-nvim-lsp",
		},
		config = function()
			-- 1. Share nvim-cmp capabilities with ALL language servers
			local capabilities = require("cmp_nvim_lsp").default_capabilities()
			vim.lsp.config("*", {
				capabilities = capabilities,
			})

			-- 2. Data Engineering per-server settings
			local custom_configs = {
				lua_ls = {
					settings = {
						Lua = {
							diagnostics = { globals = { "vim" } },
							workspace = { checkThirdParty = false },
						},
					},
				},
				bashls = {
					settings = {
						bashIde = { shellcheckPath = "shellcheck" },
					},
				},
				pyright = {
					settings = {
						python = {
							analysis = {
								typeCheckingMode = "basic",
								autoSearchPaths = true,
								useLibraryCodeForTypes = true,
							},
						},
					},
				},
				yamlls = {
					settings = {
						yaml = {
							keyOrdering = false, -- Essential for dbt/Airflow/K8s YAML
							schemas = {
								["https://json.schemastore.org/github-workflow.json"] = "/.github/workflows/*",
								["https://raw.githubusercontent.com/dbt-labs/dbt-jsonschema/main/schemas/latest/dbt_yml_files-latest.json"] = {
									"models/**/*.yml",
									"seeds/**/*.yml",
									"snapshots/**/*.yml",
								},
							},
						},
					},
				},
				terraformls = {
					filetypes = { "terraform", "terraform-vars", "tf" },
				},
			}

			-- 3. Enable all servers in one loop
			local servers = {
				"pyright",
				"ruff",
				"sqlls",
				"bashls",
				"terraformls",
				"dockerls",
				"docker_compose_language_service",
				"yamlls",
				"jsonls",
				"lua_ls",
			}

			for _, server in ipairs(servers) do
				if custom_configs[server] then
					vim.lsp.config(server, custom_configs[server])
				end
				vim.lsp.enable(server)
			end

			-- 4. Buffer-local LSP keymaps
			vim.api.nvim_create_autocmd("LspAttach", {
				group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
				callback = function(ev)
					local opts = { buffer = ev.buf, noremap = true, silent = true }

					vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
					vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, opts)   -- go to definition
					vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, opts)   -- find references
					vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)       -- rename symbol
					vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, opts)  -- code actions
					vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts) -- inspect diagnostic
					vim.keymap.set("n", "<leader>f", function()
						vim.lsp.buf.format({ async = true })
					end, opts) -- format buffer
				end,
			})
		end,
	},

}
