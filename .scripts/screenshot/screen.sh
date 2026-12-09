#!/usr/bin/env bash
display=$(mmsg get focusing-client | jq -r '"\(.monitor)"')

file="$HOME/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png"
grim -o "$display" -l 9 "$file" && wl-copy -t image/png < "$file"

notify-send -t 2000 "Screen Screenshot" "$file\nCopied to clipboard"
