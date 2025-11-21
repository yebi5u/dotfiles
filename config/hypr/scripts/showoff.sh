#!/bin/bash

### open an instance of cava in kitty###
hyprctl dispatch exec "[workspace active] kitty --title "cava" cava" &
sleep 0.3 #helps with hyprland not eating the windows"

hyprctl dispatch exec "[workspace active] kitty --title "pipez" pipes.sh &
sleep 0.3

### open portal into the matrix###
hyprctl dispatch exec "[workspace active] kitty --title "matrix_portal" unimatrix -a -s 92 -l skm"
sleep 0.3

hyprctl dispatch exec "[workspace active] kitty --title "fetch" durfetch &
sleep 0.3

### its raining in kitty###
hyprctl dispatch exec "[workspace active] kitty --title "rain" terminal-rain" &
sleep 0.3

### grow a tree in kitty###
hyprctl dispatch exec "[workspace active] kitty --title "cbonsai" cbonsai -l -i" &
