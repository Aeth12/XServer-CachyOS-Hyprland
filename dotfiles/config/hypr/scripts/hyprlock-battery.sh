#!/usr/bin/env bash
bat=$(ls -d /sys/class/power_supply/BAT* 2>/dev/null | head -n1)
cap=$(cat "$bat/capacity" 2>/dev/null || echo 0)
status=$(cat "$bat/status" 2>/dev/null || echo "Unknown")

ac_online=0
for ac in /sys/class/power_supply/*/online; do
    if [ -f "$ac" ] && [ "$(cat "$ac")" = "1" ]; then
        ac_online=1
        break
    fi
done

if [ "$ac_online" -eq 1 ] || [ "$status" = "Charging" ]; then
    echo "<span foreground=\"#ffffff\"></span>"
elif [ "$cap" -le 10 ]; then
    echo "<span foreground=\"#ffffff\">${cap}</span>"
elif [ "$cap" -le 20 ]; then
    echo "<span foreground=\"#1a0f00\">${cap}</span>"
else
    echo "<span foreground=\"#11181e\">${cap}</span>"
fi
