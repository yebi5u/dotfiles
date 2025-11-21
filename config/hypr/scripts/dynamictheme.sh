#!/bin/bash

set -eo pipefail

### Script that switches to a random wallpaper from a specified directory, and updates themeing###
VERBOSE=false  # set to true for full logs

###########################################################
# Configurable Variables #
DIR='/mnt/server/Wallpapers/'
DISPLAY_1="DP-2"
DISPLAY_2="DP-3"
BTOP_THEME_NAME="wal"
BTOP_THEME_DIR="$HOME/.config/btop/themes"
BTOP_CONF="$HOME/.config/btop/btop.conf"
KITTY_COLORS="$HOME/.cache/wal/colors-kitty.conf"

# Pick two random wallpapers
readarray -t WALLPAPERS < <(find "$DIR" -type f \( -iname "*.jpg" -o -iname "*.jpeg" -o -iname "*.png" -o -iname "*.gif" \) | shuf)

BG1="${WALLPAPERS[0]}"
BG2="${WALLPAPERS[1]}"

##########################################################
#apply wallpaper#
swww img -o "$DISPLAY_1" "$BG1" --transition-duration 0.8 --transition-step 180 \
  --transition-type bottom --transition-fps 144 --transition-pos 0,0
sleep 0.1
swww img -o "$DISPLAY_2" "$BG2" --transition-duration 0.8 --transition-step 180 \
  --transition-type bottom --transition-fps 144 --transition-pos 0,0
#updates pywal with colorscheme#
wal -i "$BG2" --saturate 0.7 -n 2> >(grep -vE 'convert|GTK2|/dev/pts' >&2)
pywalfox update

##########################################################
# --- Wait for pywal to finish and load colors ---
for i in {1..10}; do
    if [ -f "$HOME/.cache/wal/colors.sh" ]; then
        break
    fi
    sleep 0.2
done

source "$HOME/.cache/wal/colors.sh"

if [ -z "${background:-}" ] || [ -z "${foreground:-}" ]; then
    echo "[!] ERROR: Pywal colors not loaded."
    exit 1
fi

# --- Generate btop theme ---
BTOP_THEME_DIR="$HOME/.config/btop/themes"
BTOP_THEME_FILE="$BTOP_THEME_DIR/wal.theme"
BTOP_CONF="$HOME/.config/btop/btop.conf"

mkdir -p "$BTOP_THEME_DIR"

cat > "$BTOP_THEME_FILE" <<EOF
theme[main_bg] = "$background"
theme[main_fg] = "$foreground"
theme[title] = "$color6"
theme[hi_fg] = "$color4"
theme[selected_bg] = "$color4"
theme[selected_fg] = "$background"
theme[cpu_box] = "$color2"
theme[mem_box] = "$color5"
theme[net_box] = "$color1"
theme[proc_box] = "$color3"
theme[div_line] = "$color8"
theme[graph_text] = "$color7"
theme[meter_bg] = "$color0"
theme[meter_fg] = "$color4"
EOF

# --- Update btop.conf to use absolute path ---
if grep -q '^[[:space:]]*color_theme' "$BTOP_CONF"; then
    sed -i "s|^[[:space:]]*color_theme.*|color_theme = \"$BTOP_THEME_FILE\"|" "$BTOP_CONF"
else
    echo "color_theme = \"$BTOP_THEME_FILE\"" >> "$BTOP_CONF"
fi

# (Optionally reload btop)
pkill -USR1 -f btop 2>/dev/null

##########################################################
#reload hyprland to apply config changes#
hyprctl reload

#set kitty colors#
kitty @ set-colors --all ~/.cache/wal/colors-kitty.conf
