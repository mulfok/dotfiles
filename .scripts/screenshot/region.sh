#!/usr/bin/env bash
geometry=$(slurp)

if ["$geometry" -eq ""]; then
  notify-send -t 2000 "Selection cancelled"
  exit 0
fi

file="$HOME/Pictures/Screenshots/$(date +%Y%m%d%H%M%S).png"
grim -g "$geometry" -l 9 "$file" && wl-copy -t image/png < "$file"

notify-send -t 2000 "Region Screenshot" "$file\nCopied to clipboard"
