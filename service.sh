#!/system/bin/sh
CONFIG=/data/adb/modules/batterytempcontrol/config.txt

THRESHOLD=420
INTERVAL=30

if [ -f "$CONFIG" ]; then
  . "$CONFIG"
fi

while true; do
  temp=$(cat /sys/class/power_supply/battery/temp)
  if [ "$temp" -gt "$THRESHOLD" ]; then
    echo 0 > /sys/class/power_supply/battery/charging_enabled
  else
    echo 1 > /sys/class/power_supply/battery/charging_enabled
  fi
  sleep $INTERVAL
done

