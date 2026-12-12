#!/bin/bash
# Exports the STL of the basket and of the comb to stl_output, without opening any window.
# Usage: ./export.sh [part ...]   (basket and comb by default)
cd "$(dirname "$0")" || exit 1
parts=("$@")
[ ${#parts[@]} -eq 0 ] && parts=(basket comb)
mkdir -p stl_output

for part in "${parts[@]}"; do
    echo "== $part"
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/door_basket_$part.stl" -D "part=\"$part\"" door_basket.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $part failed"; exit 1; }
done
# Size of the module, boxes and height needed
echo "$log" | grep ECHO
