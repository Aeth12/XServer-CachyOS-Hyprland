#!/usr/bin/env bash
notify-send "Wi-Fi" "Scanning networks..." -t 1500
wifi_list=$(nmcli --fields "SECURITY,SSID" device wifi list | sed 1d | sed "s/  */ /g" | sed -E "s/WPA*.?\S/ /g" | sed "s/^--/ /g" | sed "s/  //g" | sed "/--/d" | awk "!seen[\$0]++")

connected=$(nmcli -fields WIFI g)
if [[ "$connected" =~ "enabled" ]]; then
    toggle="    Disable Wi-Fi"
else
    toggle="    Enable Wi-Fi"
fi

chosen=$(echo -e "$toggle\n$wifi_list" | wofi --dmenu --insensitive --prompt "Wi-Fi Networks" --width 300 --height 320 --location 3 --xoffset -15 --yoffset 46)
[ -z "$chosen" ] && exit

if [ "$chosen" = "    Enable Wi-Fi" ]; then
    nmcli radio wifi on
elif [ "$chosen" = "    Disable Wi-Fi" ]; then
    nmcli radio wifi off
else
    ssid=$(echo "$chosen" | sed "s/^ //;s/^ //" | xargs)
    if nmcli connection show | grep -q "$ssid"; then
        nmcli connection up id "$ssid" && notify-send "Wi-Fi" "Connected to $ssid"
    else
        pass=$(wofi --dmenu --password --prompt "Password for $ssid" --width 300 --height 110 --location 3 --xoffset -15 --yoffset 46)
        [ -n "$pass" ] && nmcli device wifi connect "$ssid" password "$pass" && notify-send "Wi-Fi" "Connected to $ssid"
    fi
fi
