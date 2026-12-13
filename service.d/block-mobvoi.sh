#!/system/bin/sh
# Blocks internet access for Mobvoi apps (per-UID) and known Mobvoi server IPs.
# Installed to /data/adb/service.d/ - Magisk runs it at every boot.
# Two paths are covered:
#   Wi-Fi: packets leave via wlan0 -> rejected in filter/OUTPUT (fast fail).
#   Bluetooth: Wear OS routes via lo and redirects to the phone proxy in nat/OUTPUT,
#   so those are dropped earlier, in mangle/OUTPUT, while the real destination is still visible.
# Undo: delete this file, then for iptables and ip6tables:
#   -F MOBVOI_BLOCK ; -t mangle -F MOBVOI_BLOCK
UIDS="10008 10012 10014 10017 10025 10028 10029 10034 10035 10040 10043 10048 10059 10061 10062 10063 10065"
IPS="123.59.82.10"
[ "$1" = now ] || { while [ "$(getprop sys.boot_completed)" != 1 ]; do sleep 2; done; sleep 10; }
for T in iptables ip6tables; do
  [ $T = iptables ] && LOCAL=127.0.0.0/8 || LOCAL=::1/128
  $T -w -N MOBVOI_BLOCK 2>/dev/null; $T -w -F MOBVOI_BLOCK
  $T -w -t mangle -N MOBVOI_BLOCK 2>/dev/null; $T -w -t mangle -F MOBVOI_BLOCK
  for u in $UIDS; do
    $T -w -A MOBVOI_BLOCK ! -o lo -m owner --uid-owner $u -j REJECT
    $T -w -t mangle -A MOBVOI_BLOCK -o lo ! -d $LOCAL -m owner --uid-owner $u -j DROP
  done
  $T -w -C OUTPUT -j MOBVOI_BLOCK 2>/dev/null || $T -w -I OUTPUT 1 -j MOBVOI_BLOCK
  $T -w -t mangle -C OUTPUT -j MOBVOI_BLOCK 2>/dev/null || $T -w -t mangle -I OUTPUT 1 -j MOBVOI_BLOCK
done
for ip in $IPS; do
  iptables -w -A MOBVOI_BLOCK -d $ip -j REJECT
  iptables -w -t mangle -A MOBVOI_BLOCK -d $ip -j DROP
done
