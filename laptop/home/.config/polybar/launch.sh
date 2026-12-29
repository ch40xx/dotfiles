#!/usr/bin/env bash
killall -q -u "$USER" polybar
for _ in $(seq 25); do pgrep -u "$UID" -x polybar >/dev/null || break; sleep 0.2; done
for m in $(xrandr --query | awk '/ connected/{print $1}'); do
  MONITOR=$m setsid -f polybar --reload -c "$HOME/.config/polybar/config.ini" main >"/tmp/polybar-$UID-$m.log" 2>&1
done
