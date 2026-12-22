#!/bin/bash
# Exports the STL of the module and the lid of each can type to stl_output, without opening any window.
# Usage: ./export.sh [can_type ...]   (all the ones below by default)
cd "$(dirname "$0")" || exit 1
types=("$@")
[ ${#types[@]} -eq 0 ] && types=(standard_400g medium flat small large)

export_stl()
{
    local name=$1; shift
    echo "== $name"
    log=$(env -u DISPLAY -u WAYLAND_DISPLAY QT_QPA_PLATFORM=offscreen \
          openscad -o "stl_output/can_organizer_$name.stl" "$@" can_organizer.scad 2>&1)
    local status=$?
    echo "$log" | grep -E "ECHO|WARNING|ERROR|Simple: *no"
    [ $status -eq 0 ] || { echo "Export of $name failed"; exit 1; }
}

mkdir -p stl_output
for type in "${types[@]}"; do
    export_stl "$type" -D "can_type=\"$type\"" -D 'part="print"'
    export_stl "${type}_lid" -D "can_type=\"$type\"" -D 'part="lid"'
done
