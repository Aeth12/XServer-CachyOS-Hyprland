#!/usr/bin/env bash
export GTK_THEME=Arc-Dark
waybar -c /etc/greetd/waybar/config.jsonc -s /etc/greetd/waybar/style.css &
WAYBAR_PID=$!
regreet --config /etc/greetd/regreet.toml --style /etc/greetd/regreet.css
kill $WAYBAR_PID 2>/dev/null
