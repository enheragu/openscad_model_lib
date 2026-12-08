#!/bin/bash
# Exports the STL of all the parts of each book to stl_output, without opening any window.
# Usage: ./export.sh [book ...]   (all the ones below by default)
# It needs a recent version of OpenSCAD: pages take too long with the 2021 one. Change its path here:
OPENSCAD=~/Escritorio/AppImages/OpenSCAD-2026.01.15-x86_64.AppImage

cd "$(dirname "$0")" || exit 1
books=("$@")
[ ${#books[@]} -eq 0 ] && books=(skinner fine)
mkdir -p stl_output

for book in "${books[@]}"; do
    for part in back front spine pages holder; do
        echo "== $book $part"
        log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
              "$OPENSCAD" --backend=manifold -o "stl_output/book_lamp_${book}_$part.stl" -D "book=\"$book\"" -D "part=\"$part\"" book_lamp.scad 2>&1)
        status=$?
        echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
        [ $status -eq 0 ] || { echo "Export of $book $part failed"; exit 1; }
    done
    # Length of the LED strip, height of the filament change and material of the holder
    echo "$log" | grep ECHO
done
