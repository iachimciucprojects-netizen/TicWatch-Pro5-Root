#!/system/bin/sh
# Keep screen auto-rotation OFF. On this watch something re-enables it during use (not only at
# boot), so a tiny keeper re-applies it. Cheap: checks every 10 s, writes only when it changed.
# The keeper runs as "no-autorotate.sh loop" (one instance). Undo: delete this file and reboot,
# or: pkill -f "no-autorotate.sh loop"; settings put system accelerometer_rotation 1
keeper() {
  while true; do
    if [ "$(settings get system accelerometer_rotation)" != 0 ]; then
      settings put system accelerometer_rotation 0
      settings put system user_rotation 0
    fi
    sleep 10
  done
}
case "$1" in
  loop) keeper ;;
  *)
    [ "$1" = now ] || { while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 2; done; sleep 8; }
    for p in $(pgrep -f "no-autorotate.sh loop"); do kill "$p" 2>/dev/null; done
    settings put system accelerometer_rotation 0
    settings put system user_rotation 0
    setsid sh /data/adb/service.d/no-autorotate.sh loop </dev/null >/dev/null 2>&1 &
    ;;
esac
