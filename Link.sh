#!/bin/bash

export OBJECTS="$HOME/.config/OpenLoco/objects/FLD"

if [ -n "$(rm -v -rf "$OBJECTS")" ]; then
    echo "Removed .dat files."
fi

echo "Mounting to OpenLoco objects folder..."
mkdir -p "$OBJECTS-Water"
sudo mount --bind "$PWD/Water" "$OBJECTS-Water"

# OpenLoco doesn't see regular symlinks.
#rm -v -rf "$OBJECTS-Water"
#ln -v -s "$PWD/Water" "$OBJECTS-Water"
