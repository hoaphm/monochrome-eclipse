#!/usr/bin/env bash
# Install Monochrome Eclipse for Ghostty and Yazi. Backs up what it overwrites.
set -euo pipefail

here=$(cd "$(dirname "$0")" && pwd)
stamp=$(date +%Y%m%d%H%M%S)

backup() { [ -e "$1" ] && cp -p "$1" "$1.bak.$stamp"; return 0; }

# Ghostty
ghostty_dir="${XDG_CONFIG_HOME:-$HOME/.config}/ghostty"
mkdir -p "$ghostty_dir/themes"
backup "$ghostty_dir/themes/monochrome-eclipse"
cp "$here/ghostty/monochrome-eclipse" "$ghostty_dir/themes/monochrome-eclipse"

cfg="$ghostty_dir/config"
if [ -f "$cfg" ] && grep -q '^[[:space:]]*theme[[:space:]]*=' "$cfg"; then
  backup "$cfg"
  sed -i.bak.tmp -E 's|^([[:space:]]*theme[[:space:]]*=).*|\1 monochrome-eclipse|' "$cfg"
  rm -f "$cfg.bak.tmp"
elif [ -f "$cfg" ]; then
  printf '\ntheme = monochrome-eclipse\n' >> "$cfg"
else
  printf 'theme = monochrome-eclipse\n' > "$cfg"
fi

if command -v ghostty >/dev/null 2>&1; then
  ghostty +validate-config >/dev/null && echo "ghostty: config valid"
fi

# Yazi
yazi_dir="${YAZI_CONFIG_HOME:-${XDG_CONFIG_HOME:-$HOME/.config}/yazi}"
mkdir -p "$yazi_dir"
backup "$yazi_dir/theme.toml"
cp "$here/yazi/theme.toml" "$yazi_dir/theme.toml"

echo "theme installed:"
echo "  ghostty: $ghostty_dir/themes/monochrome-eclipse"
echo "  yazi   : $yazi_dir/theme.toml"
echo
echo "Optional (your own config, not overwritten):"
echo "  yazi/init.lua.yatline-snippet  -> append into $yazi_dir/init.lua"
echo "  yazi/age-badge.main.lua        -> color constants for alchezar/age-badge"
