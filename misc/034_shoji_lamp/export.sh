#!/bin/bash
# Exports the STL of all the parts to stl_output, without opening any window.
cd "$(dirname "$0")" || exit 1
mkdir -p stl_output

for part in body lid spine top holder; do
    echo "== $part"
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/shoji_lamp_$part.stl" -D "part=\"$part\"" shoji_lamp.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $part failed"; exit 1; }
done
# Length of the LED strip and size of the paper
echo "$log" | grep ECHO
