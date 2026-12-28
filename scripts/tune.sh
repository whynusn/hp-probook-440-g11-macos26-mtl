#!/bin/sh
# tune.sh — LaunchDaemon com.local.intelxe.power: applies the power profile every 120 s.
# Profile file: /Library/Application Support/IntelXePower/profile (cool | balanced | performance; default cool)
# Switch with: sudo sh power-profile.sh cool|balanced|performance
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

PROFILE="$(cat "/Library/Application Support/IntelXePower/profile" 2>/dev/null || echo cool)"
case "$PROFILE" in
    performance)
        EPP=0; PL1=45000; PL2=65000; EET=1; GPU_MAX=2200; GPU_MIN=0; GPU_PROFILE=0; DISP_BOOST=1; DISP_MHZ=0 ;;
    balanced)
        EPP=64; PL1=32000; PL2=64000; EET=1; GPU_MAX=2200; GPU_MIN=0; GPU_PROFILE=0; DISP_BOOST=1; DISP_MHZ=0 ;;
    *)
        EPP=200; PL1=15000; PL2=30000; EET=0; GPU_MAX=1200; GPU_MIN=800; GPU_PROFILE=1; DISP_BOOST=0; DISP_MHZ=800 ;;
esac

set_if_diff debug.hybridpm.epp "$EPP"
set_if_diff debug.hybridpm.pl1_mw "$PL1"
set_if_diff debug.hybridpm.pl2_mw "$PL2"
set_if_diff debug.hybridpm.eet_off "$EET"
set_if_diff debug.intelxe.slpc_profile "$GPU_PROFILE"
set_if_diff debug.intelxe.disp_boost "$DISP_BOOST"
set_if_diff debug.intelxe.disp_boost_mhz "$DISP_MHZ"
set_if_diff debug.intelxe.disp_boost_misses 1
set_if_diff debug.intelxe.disp_boost_idle_ms 1000
set_if_diff debug.intelxe.slpc_max "$GPU_MAX"
set_if_diff debug.intelxe.slpc_min "$GPU_MIN"
set_if_diff debug.intelxe.surfvram_mb 2048

boot_sec="$(/usr/sbin/sysctl -n kern.boottime 2>/dev/null | sed -n 's/.*{ sec = \([0-9]*\),.*/\1/p')"
now_sec="$(date +%s)"
if [ -n "$boot_sec" ] && [ $((now_sec - boot_sec)) -ge 60 ]; then
    set_if_diff debug.intelxefb_psr 2
fi
exit 0
