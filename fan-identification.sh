#!/bin/bash

for d in /sys/class/hwmon/hwmon*; do 
	echo "== $d =="
	cat "$d/name"
	ls "$d" | grep -E 'fan|pwm|temp'
done

