#!/bin/bash
# Exports base and ink of each label to stl_output, and of the three together, without opening any window.
# Usage: ./export.sh [label ...]   (all, hand_soap, dish_hand and dish_glove by default)
cd "$(dirname "$0")" || exit 1
labels=("$@")
[ ${#labels[@]} -eq 0 ] && labels=(all hand_soap dish_hand dish_glove)
mkdir -p stl_output

for label in "${labels[@]}"; do
    for part in base ink; do
        echo "== $label $part"
        log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
              openscad -o "stl_output/bottle_label_${label}_$part.stl" \
              -D "label=\"$label\"" -D "part=\"$part\"" bottle_labels.scad 2>&1)
        status=$?
        echo "$log" | grep -E "WARNING|ERROR|Simple: *no"
        [ $status -eq 0 ] || { echo "Export of $label $part failed"; exit 1; }
    done
    # Size of the labels
    echo "$log" | grep ECHO
done
