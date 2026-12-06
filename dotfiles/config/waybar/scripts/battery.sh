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

if [ "$ac_online" -eq 1 ] || [ "$status" = "Charging" ] || [ "$status" = "Full" ] || [ "$status" = "Not charging" ]; then
    text=""
    class="charging"
else
    text="$cap"
    if [ "$cap" -le 10 ]; then
        class="critical"
    elif [ "$cap" -le 20 ]; then
        class="warning"
    else
        class="normal"
    fi
fi

tooltip="Battery: ${cap}% (${status})\nClick to switch Power Mode"
printf '{"text":"%s","tooltip":"%s","class":"%s"}\n' "$text" "$tooltip" "$class"
