#!/usr/bin/env bash
python3 /home/xserver/.config/hypr/scripts/battery-img.py >/dev/null
pidof hyprlock || hyprlock
