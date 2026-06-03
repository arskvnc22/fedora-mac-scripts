#!/bin/bash
cd /sys/devices/platform/applesmc.768

for f in fan1_label fan1_input fan1_min fan1_max fan1_safe fan1_output fan1_manual; do
    echo "== $f =="
    cat "$f"
done

