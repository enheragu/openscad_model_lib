#!/bin/bash
# Exports the STL of the basket, the triple basket, the triple with the corner cut and the comb to
# stl_output, without opening any window.
# Usage: ./export.sh [part ...]   (basket, triple, triple_cut and comb by default)
cd "$(dirname "$0")" || exit 1
parts=("$@")
[ ${#parts[@]} -eq 0 ] && parts=(basket triple triple_cut comb)
mkdir -p stl_output

for part in "${parts[@]}"; do
    echo "== $part"
    # The triple is the basket with three rows
    case $part in
        triple) args=(-D 'part="basket"' -D rows=3) ;;
        triple_cut) args=(-D 'part="basket"' -D rows=3 -D 'cut="right"') ;;
        *) args=(-D "part=\"$part\"") ;;
    esac
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/door_basket_$part.stl" "${args[@]}" door_basket.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $part failed"; exit 1; }
    # Size of the module, boxes and height needed
    [ "$part" != comb ] && echo "$log" | grep ECHO
done
