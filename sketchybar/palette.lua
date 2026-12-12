-- Monochrome Eclipse accents on black (sampled from the ink-monochrome wallpaper).
-- Neutral names are kept so theme/tokens.lua needs no edits; only values changed.
-- The bar body stays opaque black (ui/group.lua, bar.lua) on purpose: any tint
-- would show a seam between the two displays.
return {
    -- neutrals: cool ink instead of Blade Runner's warm red-black
    black = 0xff000000,
    hl_low = 0xff05090b,
    base = 0xff070c0f,
    surface = 0xff0b1116,
    hl_med = 0xff0f161b,
    overlay = 0xff12191d,
    hl_high = 0xff1a2227,
    muted = 0xff4e5c5f,
    subtle = 0xff6e7f82,
    text = 0xffd9e2e2,
    white = 0xffffffff,

    -- accents: one eclipse red, everything else desaturated stone
    accent = 0xff8fafae,   -- pale teal-stone: active states
    rose = 0xff9a7f8c,     -- dusty mauve: bar highlights
    love = 0xffb5483f,     -- eclipse red: alerts, popup border, accent
    orange = 0xffc4b48a,   -- muted gold: warnings
    gold = 0xffded2ae,     -- sand: warm highlight
    green = 0xffb6cfce,    -- pale teal: success
    pine = 0xffa3bccb,     -- stone blue: info

    transparent = 0x00000000,
}
