#!/bin/bash

# Base URL for the images
BASE_URL="https://raw.githubusercontent.com/PokeAPI/sprites/master/sprites/pokemon/other/dream-world"

# Local folder to save images
OUT_DIR="pokemon_svg"

# Create the folder if it doesn't exist
mkdir -p "$OUT_DIR"

# Loop through 1 to 1328 and download each SVG
for i in $(seq 1 1328); do
    FILE="$OUT_DIR/$i.svg"
    URL="$BASE_URL/$i.svg"
    echo "Downloading $URL -> $FILE"
    curl -s -o "$FILE" "$URL"
done

echo "All downloads complete. Files saved in $OUT_DIR/"

