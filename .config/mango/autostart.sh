#!/bin/bash

qjackctl >/dev/null 2>&1 &

$HOME/Apps/sni/sni >/dev/null 2>&1 &

otd-daemon >/dev/null 2>&1 &

easyeffects >/dev/null 2>&1 &

mako >/dev/null 2>&1 &

waybar >/dev/null 2>&1 &

/usr/lib/soteria-polkit/soteria >/dev/null 2>&1 &

$HOME/.scripts/wallpaper-switch --restore >/dev/null 2>&1 &

syncthingtray >/dev/null 2>&1 &
