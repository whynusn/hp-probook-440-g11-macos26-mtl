#!/bin/sh
i=0
while [ "$i" -lt 30 ]; do
    /usr/sbin/sysctl -n debug.intelxe.slpc_max >/dev/null 2>&1 && break
    sleep 1; i=$((i + 1))
done

set_if_diff() {
    cur="$(/usr/sbin/sysctl -n "$1" 2>/dev/null || echo "")"
    if [ -n "$cur" ] && [ "$cur" != "$2" ]; then
        /usr/sbin/sysctl -w "$1=$2" >/dev/null 2>&1 || true
    fi
}

set_if_diff debug.intelxe.slpc_max 2200
set_if_diff debug.intelxe.disp_boost_mhz 0
set_if_diff debug.intelxe.disp_boost_misses 1
set_if_diff debug.intelxe.disp_boost_idle_ms 1000
set_if_diff debug.intelxe.surfvram_mb 2048
set_if_diff debug.hybridpm.pl1_mw 32000
set_if_diff debug.hybridpm.pl2_mw 64000

boot_sec="$(/usr/sbin/sysctl -n kern.boottime 2>/dev/null | sed -n 's/.*{ sec = \([0-9]*\),.*/\1/p')"
now_sec="$(date +%s)"
if [ -n "$boot_sec" ] && [ $((now_sec - boot_sec)) -ge 60 ]; then
    set_if_diff debug.intelxefb_psr 2
fi
exit 0
