#!/bin/bash
# Exports the STL of the vase and of the bracket, one with each mount, to stl_output, without
# opening any window.
# Usage: ./export.sh [part ...]   (by default the vase, and the brackets, single and double, with magnets and strip)
# There are also bracket_both and bracket_flat, and bracket_double_* with two studs
cd "$(dirname "$0")" || exit 1
parts=("$@")
[ ${#parts[@]} -eq 0 ] && parts=(vase bracket_magnets bracket_strip bracket_double_magnets bracket_double_strip)
mkdir -p stl_output

for part in "${parts[@]}"; do
    echo "== $part"
    case $part in
        bracket_double_*) args=(-D 'part="bracket"' -D studs=2 -D "mount=\"${part#bracket_double_}\"") ;;
        bracket_*) args=(-D 'part="bracket"' -D "mount=\"${part#bracket_}\"") ;;
        *) args=(-D "part=\"$part\"") ;;
    esac
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/brick_vase_$part.stl" "${args[@]}" brick_vase.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $part failed"; exit 1; }
    [ "$part" = vase ] && echo "$log" | grep ECHO
done
exit 0
