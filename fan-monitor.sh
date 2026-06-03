#!/usr/bin/env bash

  SMC="/sys/devices/platform/applesmc.768"

  echo "time,fan_rpm,fan_min,fan_max,fan_manual,fan_output"

  while true; do
    now=$(date '+%Y-%m-%d %H:%M:%S')
    fan_rpm=$(cat "$SMC/fan1_input")
    fan_min=$(cat "$SMC/fan1_min")
    fan_max=$(cat "$SMC/fan1_max")
   # fan_safe=$(cat "$SMC/fan1_safe")
    fan_manual=$(cat "$SMC/fan1_manual")
    fan_output=$(cat "$SMC/fan1_output")

    echo "$now,$fan_rpm,$fan_min,$fan_max,$fan_manual,$fan_output"
    sleep 1
  done

