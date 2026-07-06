-- # ---------------------------------------
-- # imperator    CRT amber theme palette for neovim
-- # Source:     ~/.config/nvim/lua/imperator/palette.lua
-- # ---------------------------------------

---@class Palette
---@field fg  string
---@field bg  string
---@field sel string
---@field menu string
---@field no0 string
---@field no1 string
---@field no2 string
---@field re0 string
---@field re1 string
---@field re2 string
---@field gr0 string
---@field gr1 string
---@field gr2 string
---@field ye0 string
---@field ye1 string
---@field ye2 string
---@field bl0 string
---@field bl1 string
---@field bl2 string
---@field vi0 string
---@field vi1 string
---@field vi2 string
---@field cy0 string
---@field cy1 string
---@field cy2 string
---@field wh0 string
---@field wh1 string
---@field wh2 string
---@field me0 string
---@field me1 string
---@field me2 string
---@field or0 string
---@field or1 string
---@field or2 string
---@field pi0 string
---@field pi1 string
---@field pi2 string
---@field visual string
---@field nontext string
---@field magenta string
return {
-- BASICS
	fg   = "#D4A843", -- Amber Light      (main text)
	bg   = "#0E0C08", -- Deep Void        (background)
	sel  = "#1E1808", -- Ember Glow       (selection / cursorline bg)
	menu = "#141008", -- Dark Ember       (popup / float bg)
-- BLACK (backgrounds)
	no0  = "#0E0C08", -- Deep Void
	no1  = "#141008", -- Dark Ember
	no2  = "#1A1408", -- Warm Shadow
-- RED (error / danger)
	re0  = "#FF6B2B", -- Plasma Red
	re1  = "#7A2818", -- dark error
	re2  = "#3A1008", -- error bg
-- GREEN (@function = golden signal, success = radar green)
	gr0  = "#FFD700", -- Golden Signal    (@function)
	gr1  = "#8DB87A", -- Radar Green      (success / added)
	gr2  = "#1A2810", -- add bg
-- YELLOW (@string = phosphor green)
	ye0  = "#8DB8A0", -- Phosphor Green   (@string)
	ye1  = "#F0B030", -- Solar Flare      (search bg / terminal bright yellow)
	ye2  = "#2A1A08", -- dark
-- BLUE (info / link)
	bl0  = "#5B8DA8", -- Signal Blue
	bl1  = "#3A5868", -- darker info
	bl2  = "#1A2830", -- info bg
-- VIOLET (@number TS, @constant, @property)
	vi0  = "#D48840", -- Numeral Filament (@number / @constant)
	vi1  = "#4A2808", -- dark
	vi2  = "#2A1808", -- darkest
-- CYAN (@type.builtin, @keyword.function)
	cy0  = "#C8960C", -- Amber Pulse      (@type.builtin / @keyword.function)
	cy1  = "#7A5810", -- darker type      (also DAP)
	cy2  = "#2A1A08", -- type bg
-- WHITE (UI neutral labels)
	wh0  = "#8A7040", -- Tarnished Signal (UI labels)
	wh1  = "#D4A843", -- Amber Light      (terminal bright white)
	wh2  = "#1A1408", -- Warm Shadow
-- GREY (comments / borders)
	me0  = "#766035", -- Ash Ember        (comments / borders / line numbers)
	me1  = "#2A2010", -- Ember Border
	me2  = "#1E1808", -- Ember Glow       (matches sel)
-- ORANGE (@variable.parameter, markup)
	or0  = "#D4B070", -- Pale Signal      (@variable.parameter / markup)
	or1  = "#4A2808", -- dark
	or2  = "#241808", -- darkest
-- PINK (@keyword, @operator, headings)
	pi0  = "#AA9050", -- Directive Amber  (@keyword / @operator)
	pi1  = "#5E3808", -- dark
	pi2  = "#2A1808", -- darkest
	tr0  = nil,
-- EXTRA (referenced in groups.lua but absent from original palette)
	visual  = "#241C0C", -- Amber Dust    (visual selection bg)
	nontext = "#3A2E10", -- Scorched      (ghost text / very dim UI)
	magenta = "#F0B030", -- Solar Flare   (git modified)
}