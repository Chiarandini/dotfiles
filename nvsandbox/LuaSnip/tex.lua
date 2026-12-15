-- tex snippets
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

local replaces = require("noethervim.snippets").replaces

local d = ls.dynamic_node
local helper = require('noethervim-tex.luasnip_helper')
local get_visual_node = helper.get_visual_node
local tex_utils = helper.tex_utils

return {
	-- From NoetherVim-tex (LuaSnip/tex/commands.lua), which stays
	-- switched off while this copy loads. Delete this to bring it back.
	replaces(
		{ owner = "NoetherVim-tex", file = "LuaSnip/tex/commands.lua", trigger = "href" },
		s(
			{ trig = "href", dscr = "The hyperref package's href{}{} command (for url links)" },
			fmta([[\href{<>}{<>}]], {
				i(1, "url"),
				i(2, "display name"),
			})
		)
	),
	replaces(
		{ owner = "NoetherVim-tex", file = "LuaSnip/tex/math.lua", trigger = "((" },
		s(
			{ snippetType = "autosnippet",trig = '((', wordTrig = false, name='Parenthesis'},
			{t('\\left('), d(1, get_visual_node), t('\\right)')},
			{
				condition = tex_utils.in_mathzone,
				show_condition = tex_utils.in_mathzone,
			}
		)
	),
}
