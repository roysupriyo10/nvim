-- Mason's clangd comes from clangd/clangd GitHub releases, which ship no linux-arm64
-- build. There, clangd comes from the system package (`pacman -S clang`) instead.
local mason_clangd = not (jit.os == "Linux" and jit.arch == "arm64")
if not mason_clangd then
	vim.lsp.enable("clangd")
end

local ensure_installed = {
	"astro",
	"bashls",
	"cssls",
	"dockerls",
	"eslint",
	"gopls",
	"html",
	"jsonls",
	"lua_ls",
	"pyright",
	"rust_analyzer",
	"taplo",
	"tailwindcss",
	"ts_ls",
	"yamlls",
	"emmet_language_server",
	"marksman",
}
if mason_clangd then
	table.insert(ensure_installed, "clangd")
end

return {
	"mason-org/mason-lspconfig.nvim",
	dependencies = { "mason-org/mason.nvim", "neovim/nvim-lspconfig" },
	event = { "BufReadPre", "BufNewFile" },
	opts = {
		ensure_installed = ensure_installed,
		-- ts_ls is enabled by plugin/lsp/tsgo.lua when native TypeScript is unavailable,
		-- or when toggled with <leader>tlsp.
		-- jsonls schemas: plugin/lsp/jsonls.lua (cache + :JsonSchemasRefresh).
		-- taplo: plugin/lsp/taplo.lua; workspace + schema local to ~/.config/tmux-manager/.
		automatic_enable = {
			exclude = {
				"taplo",
				"ts_ls",
				"remark_ls",
				"markdown_oxide",
				"ltex",
				"ltex_plus",
				"harper_ls",
				"prosemd_lsp",
				"vale_ls",
				"grammarly",
				"mpls",
				"rumdl",
				"panache",
			},
		},
	},
}
