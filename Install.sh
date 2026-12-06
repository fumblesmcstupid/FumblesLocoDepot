#!/bin/bash

export OBJECTS="$HOME/.config/OpenLoco/objects"
export FLD="$OBJECTS/FLD"


# Undo the effects of Link.sh if present.
if mountpoint -q "$FLD-Water"; then
    echo "Unmounting repository..."
    sudo umount "$FLD-Water"; rmdir -v "$FLD-Water"
fi

echo "Copying .dat files over..."
rm -rf "$FLD"
mkdir -p "$FLD"
cp */*.dat "$FLD/" -v
