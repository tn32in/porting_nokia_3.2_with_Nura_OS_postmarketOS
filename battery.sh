#!/bin/sh
VBAT=""
for d in /sys/bus/iio/devices/iio:device*; do
[ "(cat "d/in_voltage_vbat_sns_label" 2>/dev/null)" = "vbat_sns" ] && VBAT=(cat "d/in_voltage_vbat_sns_input") && break
done
[ -z "VBAT" ] && { echo "vbat_sns not found"; exit 1; }PCT=(( (VBAT - 3300000) * 100 / (4350000 - 3300000) ))
[ "PCT" -gt 100 ] && PCT=100[ "PCT" -lt 0 ] && PCT=0
echo "battery: $((VBAT/1000)) mV, approx ${PCT}%"
