#!/usr/bin/env bash
current=$(powerprofilesctl get)
options="  Performance\n  Balanced\n  Power Saver"

chosen=$(echo -e "$options" | wofi --dmenu --insensitive --prompt "Power Mode ($current)" --width 260 --height 185 --location 3 --xoffset -15 --yoffset 46)
[ -z "$chosen" ] && exit

case "$chosen" in
    *"Performance"*) powerprofilesctl set performance && notify-send "Power Profile" "Switched to Performance" ;;
    *"Balanced"*)    powerprofilesctl set balanced && notify-send "Power Profile" "Switched to Balanced" ;;
    *"Power Saver"*) powerprofilesctl set power-saver && notify-send "Power Profile" "Switched to Power Saver" ;;
esac
