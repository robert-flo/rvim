--- Theme-wide highlight refinements, ported from nvim2k (plugin/after/highlights.lua).
--- Dark themes (solarized-osaka, onedark) get the block exactly as the nvim2k author
--- designed and tested it: every background cleared to none, plus fixed search, cursor
--- and visual colors. Opaque dark themes (blade-runner) keep their own opaque background
--- (#141A28, required for Ghostty's bloom shader) and native palette untouched. Clavis Light
--- is left untouched: without changing the terminal (niri) background, clearing backgrounds
--- in light mode would put light text over the terminal's dark background, so the light
--- theme keeps its own opaque values.
local M = {}

local transparent_groups = {
	"Normal",
	"NormalFloat",
	"FloatBorder",
	"Pmenu",
	"Terminal",
	"EndOfBuffer",
	"FoldColumn",
	"Folded",
	"SignColumn",
}

local dark_colors = {
	Search = { bg = "#8BCD5B", fg = "#202020" },
	CurSearch = { bg = "#EFBD5D", fg = "#000000" },
	IncSearch = { bg = "#F15664", fg = "#000000" },
	CursorLine = { bg = "#1A1A1F" },
	CursorColumn = { bg = "#1A1A1F" },
	Visual = { bg = "#103070" },
}

local dark_themes = { ["solarized-osaka"] = true, ["onedark"] = true, ["blade-runner"] = true }
local opaque_dark_themes = { ["blade-runner"] = true }
local light_themes = { ["clavis-light"] = true }

-- Groups the light theme paints with an opaque light float background and that
-- no dark theme defines. A stale light value can survive a theme switch through
-- Neovim's default-highlight restoration, so in dark mode they are re-linked to
-- their float parents instead of being left behind.
local relink_to_float = {
	{ "FloatTitle", "FloatBorder" },
	{ "WhichKeyNormal", "NormalFloat" },
	{ "WhichKeyBorder", "FloatBorder" },
	{ "WhichKeyTitle", "FloatTitle" },
	{ "SnacksPickerBorder", "FloatBorder" },
	{ "SnacksPickerTitle", "FloatBorder" },
}

-- Subset of float groups not defined by opaque dark themes (e.g. blade-runner defines
-- FloatTitle and WhichKeyBorder itself, so only the remaining groups are re-linked).
local opaque_relink_to_float = {
	{ "WhichKeyNormal", "NormalFloat" },
	{ "WhichKeyTitle", "FloatTitle" },
	{ "SnacksPickerBorder", "FloatBorder" },
	{ "SnacksPickerTitle", "FloatTitle" },
}

--- Dark mode is decided by the active theme identity; for unknown themes
--- (colorscheme picker previews, ad-hoc :colorscheme) fall back to background.
--- Whether the active theme is dark, decided by theme identity; for unknown
--- themes (colorscheme picker previews, ad-hoc :colorscheme) fall back to
--- background. Public so other modules style against the theme, not the flag.
function M.is_dark()
	local name = vim.g.colors_name
	if dark_themes[name] then
		return true
	end
	if light_themes[name] then
		return false
	end
	return vim.o.background ~= "light"
end

--- Apply refinements for the active theme.
--- Dark: full nvim2k block, verbatim. Light: no-op (see file comment).
function M.apply()
	-- Keep background in step with the theme identity. Switching themes through
	-- the colorscheme picker never updates it, which leaves the whole session
	-- reading the previous theme's mode.
	if dark_themes[vim.g.colors_name] then
		vim.o.background = "dark"
	elseif light_themes[vim.g.colors_name] then
		vim.o.background = "light"
	end

	if not M.is_dark() then
		return
	end

	if opaque_dark_themes[vim.g.colors_name] then
		for _, pair in ipairs(opaque_relink_to_float) do
			vim.api.nvim_set_hl(0, pair[1], { link = pair[2] })
		end
		return
	end

	for _, group in ipairs(transparent_groups) do
		vim.api.nvim_set_hl(0, group, { bg = "none" })
	end
	for group, opts in pairs(dark_colors) do
		vim.api.nvim_set_hl(0, group, opts)
	end
	for _, pair in ipairs(relink_to_float) do
		vim.api.nvim_set_hl(0, pair[1], { link = pair[2] })
	end
end

--- Register the ColorScheme hook so refinements re-apply on every theme change
--- (startup, <leader>QT cycle, colorscheme picker previews).
function M.setup()
	local group = vim.api.nvim_create_augroup("RvimHighlights", { clear = true })
	vim.api.nvim_create_autocmd("ColorScheme", {
		group = group,
		pattern = "*",
		callback = function()
			M.apply()
		end,
	})
end

return M
