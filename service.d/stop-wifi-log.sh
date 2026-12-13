#!/system/bin/sh
# Stops Qualcomm's Wi-Fi diagnostic logger (cnss_diag), which the stock firmware starts
# on every boot and which writes ~10 MB/min of firmware logs to /data/vendor/wifi/wlan_logs.
# Wi-Fi itself does not depend on it. Installed to /data/adb/service.d/ (run by Magisk at boot).
# Undo: delete this file and reboot, or run `start vendor.cnss_diag`.
[ "$1" = now ] || { while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 2; done; sleep 15; }
stop vendor.cnss_diag
rm -f /data/vendor/wifi/wlan_logs/*
