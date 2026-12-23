#!/bin/bash

DIR="$HOME/.config/fastfetch/shadow"
GIF="$DIR/shadow.gif"
FRAMES="$DIR/frames"

mkdir -p "$FRAMES"
rm -f "$FRAMES"/*.ans

# Extract 8 frames per second
TMP=$(mktemp -d)

ffmpeg -loglevel error -i "$GIF" \
  -vf "fps=8" "$TMP/frame_%04d.png"

# Convert every frame to colored ASCII art
for frame in "$TMP"/*.png; do
    name=$(basename "$frame" .png)

    chafa -f symbols \
      --symbols ascii \
      --size 36x20 \
      --scale max \
      "$frame" > "$FRAMES/$name.ans"
done

rm -rf "$TMP"

echo "Shadow animation converted!"
