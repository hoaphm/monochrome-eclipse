# Monochrome Eclipse

Ink-monochrome theme for **Ghostty**, **Yazi** and **SketchyBar**, sampled from a
monochrome fantasy wallpaper (black sky, mist white, single eclipse red).

| Role | Color |
| --- | --- |
| background | `#070C0F` |
| foreground | `#D9E2E2` |
| cursor / red accent | `#B5483F` |
| selection | `#22343A` |
| stone gray | `#49595D` |

Palette is a desaturated ink set: pale teal `#B6CFCE`, stone blue `#A3BCCB`,
muted gold `#C4B48A`, sage `#8FA88F`, dusty mauve `#A88A9E`. The eclipse red
appears only on errors and the cursor.

## Install

```sh
git clone https://github.com/hoaphm/monochrome-eclipse.git
cd monochrome-eclipse
./install.sh
```

`install.sh` backs up anything it overwrites (`*.bak.<timestamp>`).

### Ghostty

Copies `ghostty/monochrome-eclipse` into `~/.config/ghostty/themes/` and sets
`theme = monochrome-eclipse` in `~/.config/ghostty/config`.

Reload with <kbd>Cmd</kbd>+<kbd>Shift</kbd>+<kbd>,</kbd> or open a new window.

### Yazi

Copies `yazi/theme.toml` to `~/.config/yazi/theme.toml`.

That file inlines the whole palette on purpose: **Yazi 26.9.1 does not load
`flavors/*.yazi/flavor.toml`** — only the inline `theme.toml` takes effect.

Two files are part of your own config, so the script does not touch them:

- `yazi/init.lua` — append the block in `yazi/init.lua.yatline-snippet` for the
  Yatline status bar (requires the `imsi32/yatline` plugin).
- `yazi/plugins/age-badge.yazi/main.lua` — if you use `alchezar/age-badge`,
  swap its color constants for the ones in `yazi/age-badge.main.lua`.

### SketchyBar

`sketchybar/palette.lua` is a drop-in replacement for
`~/.config/sketchybar-omniwm/theme/palette.lua` in the
[sketchybar-omniwm](https://github.com/hoaphm) setup. Neutral slot names are kept
(`black`, `base`, `muted`, `text`, …) so `theme/tokens.lua` needs no edit; only
the values change. The bar body stays opaque black on purpose — tinting it shows
a seam between two displays.

```sh
cp sketchybar/palette.lua ~/.config/sketchybar-omniwm/theme/palette.lua
sketchybar --reload
```

## Preview

Ghostty, Yazi and SketchyBar share one palette, so terminal, file manager and bar
read as one surface.

## Notes

- Tested on Ghostty 1.3.x and Yazi 26.9.1 (macOS, `display-p3`).
- Ghostty config keeps `background-opacity` / `background-blur` untouched; the
  theme only supplies colors.
- The Blade Runner bloom shaders lock their background to `#141A28`, so they are
  not compatible with this palette.
