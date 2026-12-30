#!/bin/bash
# Exports the STL of all the parts to stl_output, without opening any window. There are two bodies, for the
# cable in the back or in the bottom.
# It needs a recent version of OpenSCAD. Change its path here:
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

for part in body lid spine top panel_cover panel_spine panel_back panel_top holder clamp; do
    export_stl "shoji_lamp_$part" shoji_lamp.scad -D "part=\"$part\""
done
# Length of the LED strip
echo "$log" | grep ECHO
export_stl shoji_lamp_body_bottom shoji_lamp.scad -D 'part="body"' -D 'cable_exit="bottom"'
export_stl cord_clamp_test ../../utils/cord_clamp.scad
