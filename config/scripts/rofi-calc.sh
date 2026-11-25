#!/usr/bin/env bash
#state: Shown
#~/grv-dots/config/scripts/rofi-calc.sh

rofi -show calc -modi calc -no-show-match -no-sort \
  -calc-command "echo -n '{result}' | wl-copy" \
  -theme-str 'window { height: 220px; } listview { dynamic: false; fixed-height: true; lines: 4; }'
