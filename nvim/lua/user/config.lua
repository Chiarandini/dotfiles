---@type noethervim.UserConfig
return {
	colorscheme = "gruvbox",
	statusline = {
		style  = { edge_style = "round" }, -- "round" | "slant" | "pointy" | "straight" | "bubbly"
		layout = { profile = false },      -- writing/code profile marker; click it for the live option values
	},
	completion = { style = "supertab" },
	q_close = { oil = true },
	-- The Obsidian vault is named in lua/user/plugins/obsidian.lua.
	-- snippets_disabled = {
	-- 	  { ft = "tex", trigger = "-2>", owner = "NoetherVim-tex", file = "LuaSnip/tex/math.lua" },
	-- }
}
