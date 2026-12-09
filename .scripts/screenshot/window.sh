#!/usr/bin/env bash
geometry=$(mmsg get focusing-client | jq -r '"\(.x),\(.y) \(.width)x\(.height)"')
[ -z "$geometry" ] && exit 1

file="$HOME/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png"
grim -g "$geometry" -l 9 "$file" && wl-copy -t image/png < "$file"

notify-send -t 2000 "Window Screenshot" "$file\nCopied to clipboard."
