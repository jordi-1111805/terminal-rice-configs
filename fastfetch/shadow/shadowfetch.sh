#!/bin/bash

DIR="$HOME/.config/fastfetch/shadow"
FRAMES="$DIR/frames"
INFO_COL=42
FRAME_WIDTH=40
FRAME_HEIGHT=20

if [ ! -f "$FRAMES/frame_0001.ans" ]; then
    "$DIR/convert.sh"
fi

INFO=$(mktemp)

fastfetch --logo none --pipe false> "$INFO"

clear
tput civis

cleanup() {
    tput cnorm
    rm -f "$INFO"
    clear
    exit 0
}

trap cleanup INT TERM EXIT

# Print Fastfetch line by line at the right position
row=0
while IFS= read -r line; do
    tput cup "$row" "$INFO_COL"
    printf '%s' "$line"
    ((row++))
done < "$INFO"

# Play animation
while true; do
    for frame in "$FRAMES"/*.ans; do
        tput cup 3 2
        printf '%s' "$(cat "$frame")"
        sleep 0.12
    done
done
