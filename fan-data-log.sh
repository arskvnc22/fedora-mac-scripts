#!/usr/bin/env bash

  set -euo pipefail

  SMC="/sys/devices/platform/applesmc.768"
  echo "helo"
  echo "time,fan_rpm,fan_manual,fan_output,cpu_package_c,core0_c,core1_c,mem_total_mib,mem_used_mib,mem_available_mib,swap_used_mib,load1"

  while true; do
    now=$(date '+%Y-%m-%d %H:%M:%S')

    fan_rpm=$(cat "$SMC/fan1_input")
    fan_manual=$(cat "$SMC/fan1_manual")
    fan_output=$(cat "$SMC/fan1_output")

    sensor_output=$(sensors)
    cpu_package_c=$(echo "$sensor_output" | awk '/Package id 0:/ {print $4}' | tr -d '+°C')
    core0_c=$(echo "$sensor_output" | awk '/Core 0:/ {print $3}' | tr -d '+°C')
    core1_c=$(echo "$sensor_output" | awk '/Core 1:/ {print $3}' | tr -d '+°C')

    mem_total_mib=$(free -m | awk '/^Mem:/ {print $2}')
    mem_used_mib=$(free -m | awk '/^Mem:/ {print $3}')
    mem_available_mib=$(free -m | awk '/^Mem:/ {print $7}')
    swap_used_mib=$(free -m | awk '/^Swap:/ {print $3}')

    load1=$(awk '{print $1}' /proc/loadavg)

    echo "$now,$fan_rpm,$fan_manual,$fan_output,$cpu_package_c,$core0_c,$core1_c,$mem_total_mib,$mem_used_mib,$mem_available_mib,$swap_used_mib,$load1"

    sleep 1
  done

