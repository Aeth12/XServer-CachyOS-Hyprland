#!/usr/bin/env bash
options="  Lock\n    Logout\n    Suspend\n  Reboot\n⏻  Shutdown"

chosen=$(echo -e "$options" | wofi --dmenu --insensitive --prompt "Power" --width 200 --height 225 --location 3 --xoffset -10 --yoffset 46)
[ -z "$chosen" ] && exit

case "$chosen" in
    *"Lock"*)     pidof hyprlock || hyprlock ;;
    *"Logout"*)   uwsm stop 2>/dev/null || hyprctl dispatch exit 0 || loginctl terminate-user "$USER" ;;
    *"Suspend"*)  systemctl suspend ;;
    *"Reboot"*)   systemctl reboot ;;
    *"Shutdown"*) systemctl poweroff ;;
esac
