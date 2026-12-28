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
# Display boost (0.1.8 xe_slpcboost.h, docs/design/DESIGN-display-boost.md): the adaptive miss trigger + the idle-exit
# lease raise the GT's minimum clock for 200-400 ms when a frame misses its vblank or the display wakes from quiet.
# disp_boost_mhz 0 = the top step is the display boost ceiling; step0/step1 0 = the driver's midpoints.
# The boost is refused while slpc_profile is 1 (power saving, i915's rule), so cool runs slpc_profile 0: the sustained
# ceiling (1200 MHz), slpc_min (800 MHz), PL1/PL2 and EPP still bound the power.
# disp_boost_max_mhz (blackrion mtl-smooth): the display boost's own ceiling, 0 = slpc_max. cool sets it to RP0 so the
# boost can clear missed frames (upstream: blur 90 -> 173-177 fps) while SLPC's sustained ceiling stays 1200.
# disp_boost_adapt: 1 = the adaptive stepped trigger (upstream default; it holds off when a step does not clear the
# misses). On this MTL the miss rate is dominated by the app's present phase, not by the GPU time, so the adaptive
# trigger judged every step ineffective and held off most of the time (debug.intelxe.disp_boost_stats: ineffective 21,
# hold_total_ms 379000). cool runs 0 = the plain lease: every missed vblank renews a 200 ms lease at the boost ceiling,
# so the GPU sits at RP0 while frames miss and drops back to slpc_max 200 ms after the last miss.
case "$PROFILE" in
    performance)
        EPP=0; PL1=45000; PL2=65000; EET=1; GPU_MAX=2200; GPU_MIN=0; GPU_PROFILE=0; DISP_BOOST=1; DISP_MHZ=0; DISP_MAX=0; DISP_ADAPT=1 ;;
    balanced)
        EPP=64; PL1=32000; PL2=64000; EET=1; GPU_MAX=2200; GPU_MIN=0; GPU_PROFILE=0; DISP_BOOST=1; DISP_MHZ=0; DISP_MAX=0; DISP_ADAPT=1 ;;
    *)
        EPP=200; PL1=15000; PL2=30000; EET=0; GPU_MAX=1200; GPU_MIN=800; GPU_PROFILE=0; DISP_BOOST=1; DISP_MHZ=0; DISP_MAX=2200; DISP_ADAPT=0 ;;
esac

set_if_diff debug.hybridpm.epp "$EPP"
set_if_diff debug.hybridpm.pl1_mw "$PL1"
set_if_diff debug.hybridpm.pl2_mw "$PL2"
set_if_diff debug.hybridpm.eet_off "$EET"
set_if_diff debug.intelxe.slpc_profile "$GPU_PROFILE"
set_if_diff debug.intelxe.disp_boost "$DISP_BOOST"
set_if_diff debug.intelxe.disp_boost_mhz "$DISP_MHZ"
set_if_diff debug.intelxe.disp_boost_max_mhz "$DISP_MAX"
set_if_diff debug.intelxe.disp_boost_adapt "$DISP_ADAPT"
set_if_diff debug.intelxe.disp_boost_step0_mhz 0
set_if_diff debug.intelxe.disp_boost_step1_mhz 0
set_if_diff debug.intelxe.disp_boost_misses 1
set_if_diff debug.intelxe.disp_boost_ms 200
set_if_diff debug.intelxe.disp_boost_idle_ms 400
set_if_diff debug.intelxe.slpc_max "$GPU_MAX"
set_if_diff debug.intelxe.slpc_min "$GPU_MIN"
set_if_diff debug.intelxe.surfvram_mb 2048
# NMXAccel: a present waits this long for the frame's GPU work before showing it anyway. 800 ms (the 0.1.8 release
# binary's value) so a frame that takes 100-800 ms while shaders compile is shown complete instead of mid-render.
set_if_diff debug.nmxaccel_surf_wait_ms 800

boot_sec="$(/usr/sbin/sysctl -n kern.boottime 2>/dev/null | sed -n 's/.*{ sec = \([0-9]*\),.*/\1/p')"
now_sec="$(date +%s)"
if [ -n "$boot_sec" ] && [ $((now_sec - boot_sec)) -ge 60 ]; then
    set_if_diff debug.intelxefb_psr 2
fi
exit 0
