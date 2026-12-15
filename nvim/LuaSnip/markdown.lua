---@diagnostic disable: unused-local
local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local isn = ls.indent_snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local r = ls.restore_node
local events = require("luasnip.util.events")
local ai = require("luasnip.nodes.absolute_indexer")
local extras = require("luasnip.extras")
local l = extras.lambda
local rep = extras.rep
local p = extras.partial
local m = extras.match
local n = extras.nonempty
local dl = extras.dynamic_lambda
local fmt = require("luasnip.extras.fmt").fmt
local fmta = require("luasnip.extras.fmt").fmta
local conds = require("luasnip.extras.expand_conditions")
local postfix = require("luasnip.extras.postfix").postfix
local types = require("luasnip.util.types")
local parse = require("luasnip.util.parser").parse_snippet

-- The visual selection as an editable insert node, or an empty one. To wrap
-- text: select it, press <Tab> (LuaSnip cuts it), then type the trigger and
-- <Tab> again.
local function selection(_, parent)
	local raw = parent.snippet.env.LS_SELECT_RAW
	if #raw > 0 then return sn(nil, i(1, raw)) end
	return sn(nil, i(1))
end

return {
	-- `_` rather than `*` for italics: Prettier, which formats markdown on
	-- <Leader>ff, rewrites `*x*` to `_x_` anyway.
	s({ trig = "b", name = "bold", dscr = "**bold**, around the selection if any" },
		fmta("**<>**", { d(1, selection) })),
	s({ trig = "i", name = "italic", dscr = "_italic_, around the selection if any" },
		fmta("_<>_", { d(1, selection) })),
	s({
		trig = "link",
		name = "markdown_link",
		dscr = "Create markdown link [txt](url)",
	}, {
		t("["),
		i(1),
		t("]("),
		f(function(_, snip)
			return snip.env.TM_SELECTED_TEXT[1] or {}
		end, {}),
		t(")"),
		i(0),
	}),
	s({
			trig = "metadata",
			name = "metadata",
			dscr = "add metadata",
		},
		fmta([[
		---
		id: <>
		alias: <>
		tags:
		  - <>
		---
		<>
		]], {
			i(1),
			i(2),
			i(3),
			i(0)
		})
	),
},
{
	s(
		'RZ',
		{t('Riemann-Zeta Function')},
		{
			autotrig = true,
		}
	),

}
