#!/bin/bash
# Exports the STL of base, lid and template to stl_output, without opening any window.
# Usage: ./export.sh [part ...]   (all of them by default)
cd "$(dirname "$0")" || exit 1
parts=("$@")
[ ${#parts[@]} -eq 0 ] && parts=(base lid template)
mkdir -p stl_output

for part in "${parts[@]}"; do
    echo "== $part"
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/button_cover_$part.stl" -D "part=\"$part\"" button_cover.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $part failed"; exit 1; }
done
# Size of the cover and length of the pin
echo "$log" | grep ECHO
