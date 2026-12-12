--- @sync entry
-- Age badge: a colored chip next to each file: crimson (just modified)
-- cooling through amber and teal to blue (long ago). Inspired by OneCommander.
--
-- setup() options:
--   position = "left" (before icon/name, default) | "right" (after the size)
--   pad      = add a blank cell on the badge's outer edge (left for "left",
--              right for "right")
--   compact  = true (default) for a 3-cell chip, false to widen it to 5 cells

local DAY   = 86400
local MONTH = 30 * DAY
local YEAR  = 365 * DAY

-- Monochrome Eclipse palette. Fresh files run hot
-- (crimson -> amber), then cool through teal and blue to dim grey.
local CRIMSON = "#B5483F"
local AMBER   = "#C4B48A"
local TEAL    = "#B6CFCE"
local BLUE    = "#A3BCCB"
local DIM     = "#6E7F82"

-- "#rrggbb" -> r, g, b as 0..255 numbers.
local function rgb(hex)
	return tonumber(hex:sub(2, 3), 16), tonumber(hex:sub(4, 5), 16), tonumber(hex:sub(6, 7), 16)
end

-- Linear mix of two "#rrggbb" colors, t in 0..1.
local function mix(from, to, t)
	if t < 0 then t = 0 elseif t > 1 then t = 1 end
	local fr, fg, fb = rgb(from)
	local tr, tg, tb = rgb(to)
	return string.format("#%02x%02x%02x", math.floor(fr + (tr - fr) * t + 0.5),
		math.floor(fg + (tg - fg) * t + 0.5), math.floor(fb + (tb - fb) * t + 0.5))
end

-- Clamped position of age in [low, high), as 0..1.
local function lerp(age, low, high)
	local ratio = (age - low) / (high - low)
	if ratio < 0 then return 0 elseif ratio > 1 then return 1 end
	return ratio
end

-- Map age onto the palette: crimson->amber in the first day, amber->teal
-- within a week, teal->blue over the year, then blue->dim beyond it.
local function age_style(age)
	if age < DAY then
		return mix(CRIMSON, AMBER, lerp(age, 0, DAY))
	elseif age < 8 * DAY then
		return mix(AMBER, TEAL, lerp(age, DAY, 8 * DAY))
	elseif age < YEAR then
		return mix(TEAL, BLUE, lerp(age, 8 * DAY, YEAR))
	else
		return mix(BLUE, DIM, lerp(age, YEAR, 10 * YEAR))
	end
end

-- Compact age label: single uppercase unit letter, at most two digits.
-- Minutes and months share "M" but are told apart by color (amber vs blue).
local function readable_age(age)
	if age < 60 then
		return string.format("%dS", age)    -- 0..59
	elseif age < 3600 then
		return string.format("%dM", age // 60) -- 1..59
	elseif age < DAY then
		return string.format("%dH", age // 3600) -- 1..23
	elseif age < 61 * DAY then
		return string.format("%dD", age // DAY) -- 1..60
	elseif age < YEAR then
		return string.format("%dM", age // MONTH) -- 2..12
	else
		local years = age // YEAR
		return string.format("%dY", years > 99 and 99 or years)
	end
end

-- Pad text to width with space on both sides; any odd cell goes to the left,
-- so the label sits just right of center rather than flush to an edge.
local function pad_sides(text, width)
	local slack = width - #text
	if slack <= 0 then return text end
	local right = slack // 2
	return string.rep(" ", slack - right) .. text .. string.rep(" ", right)
end

-- Build the colored age chip for a file, or a blank pad if mtime is unknown.
-- width is the total cell count; extra cells become colored padding.
local function chip(file, width)
	local cha = file.cha
	local mtime = math.floor(cha and cha.mtime or 0)
	if mtime == 0 then return ui.Span(string.rep(" ", width)) end

	local age = math.floor(ya.time() - mtime)
	if age < 0 then age = 0 end

	local background = age_style(age)
	return ui.Span(pad_sides(readable_age(age), width)):fg("#070C0F"):bg(background)
end

return {
	setup = function(_, opts)
		opts = opts or {}
		local pad = opts.pad and true or false
		-- compact (default) is a snug 3-cell chip; otherwise widen to 5 cells.
		local width = opts.compact == false and 5 or 3

		if opts.position == "right" then
			-- order > Linemode's own padding (2000) puts the chip last, flush to the
			-- column edge; that built-in padding then separates it from the size.
			-- pad adds the optional trailing space on the outer (right) edge.
			Linemode:children_add(function(self)
				local parts = { chip(self._file, width) }
				if pad then parts[#parts + 1] = ui.Span(" ") end
				return ui.Line(parts)
			end, 2500)
		else
			-- order < padding (1000) places the chip at the very start, before the
			-- icon; pad sits on its left, the leading edge.
			Entity:children_add(function(self)
				local parts = {}
				if pad then parts[#parts + 1] = ui.Span(" ") end
				parts[#parts + 1] = chip(self._file, width)
				return ui.Line(parts)
			end, 500)
		end
	end,
}
