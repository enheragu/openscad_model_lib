#!/bin/bash
# Exports the STL of the spoon for each amount to stl_output, without opening any window.
# Usage: ./export.sh [amount ...]   amounts with their unit, such as 4g or 2.5ml (by default 3g, 4g and 5g)
# DENSITY=0.7 ./export.sh 4g   sets the density of the powder, in g/ml
cd "$(dirname "$0")" || exit 1
amounts=("$@")
[ ${#amounts[@]} -eq 0 ] && amounts=(3g 4g 5g)
mkdir -p stl_output

for item in "${amounts[@]}"; do
    [[ $item =~ ^([0-9]+(\.[0-9]+)?)(g|ml)$ ]] || { echo "Wrong amount: $item (use 4g or 2.5ml)"; exit 1; }
    echo "== $item"
    args=(-D "amount=${BASH_REMATCH[1]}" -D "unit=\"${BASH_REMATCH[3]}\"")
    [ -n "$DENSITY" ] && args+=(-D "density=$DENSITY")
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/dosing_spoon_$item.stl" "${args[@]}" dosing_spoon.scad 2>&1)
    status=$?
    echo "$log" | grep -E "WARNING|ERROR|ECHO|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $item failed"; exit 1; }
done
exit 0
