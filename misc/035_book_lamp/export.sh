#!/bin/bash
# Exports the STL of all the parts of each book to stl_output, without opening any window. There are three
# versions of the pages, one for each place where the cable can come out.
# Front and spine have two files each, one for each color.
# Usage: ./export.sh [book ...]   (all the ones below by default)
# It needs a recent version of OpenSCAD: pages take too long with the 2021 one. Change its path here:
OPENSCAD=~/Escritorio/AppImages/OpenSCAD-2026.01.15-x86_64.AppImage

cd "$(dirname "$0")" || exit 1
mkdir -p stl_output

export_stl()  # name, scad file, [parameters]
{
    echo "== $1"
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          "$OPENSCAD" --backend=manifold -o "stl_output/$1.stl" "${@:3}" "$2" 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR"
    [ $status -eq 0 ] || { echo "Export of $1 failed"; exit 1; }
}

books=("$@")
[ ${#books[@]} -eq 0 ] && books=(skinner fine)

for book in "${books[@]}"; do
    for part in back front_color front_ink spine_color spine_ink pages holder clamp; do
        export_stl "book_lamp_${book}_$part" book_lamp.scad -D "book=\"$book\"" -D "part=\"$part\""
    done
    # Length of the LED strip and size of the card
    echo "$log" | grep ECHO
    for cable_exit in bottom_spine bottom_pages; do
        export_stl "book_lamp_${book}_pages_$cable_exit" book_lamp.scad -D "book=\"$book\"" -D 'part="pages"' -D "cable_exit=\"$cable_exit\""
    done
done
export_stl cord_clamp_test ../../utils/cord_clamp.scad
