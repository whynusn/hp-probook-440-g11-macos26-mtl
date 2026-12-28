#!/bin/sh
# power-profile.sh cool|balanced|performance — switch the CPU (HybridPM) and GPU (IntelXe) power profile now and persist it.
# Installs tune.sh (this directory) to /Library/Application Support/IntelXePower/tune.sh and writes the profile file
# that the LaunchDaemon com.local.intelxe.power re-applies every 120 s.
#
#   cool        EPP 200, PL1 15 W / PL2 30 W, GPU sustained max 1200 MHz / min 800 MHz, adaptive display boost on with
#               its own ceiling at RP0 2200 MHz (only on missed vblanks, holds off when ineffective) (default)
#   balanced    EPP 64, PL1 32 W / PL2 64 W, GPU max 2200 MHz, adaptive display boost on
#   performance EPP 0, PL1 45 W / PL2 65 W, GPU max 2200 MHz, adaptive display boost on
set -eu
[ "$(id -u)" -eq 0 ] || { echo "run with sudo: sudo sh \"$0\" cool|balanced|performance"; exit 1; }
P="${1:-}"
case "$P" in cool|balanced|performance) ;; *) echo "usage: sudo sh $0 cool|balanced|performance"; exit 1 ;; esac
H=$(cd "$(dirname "$0")" && pwd)
D="/Library/Application Support/IntelXePower"
mkdir -p "$D"
install -o root -g wheel -m 755 "$H/tune.sh" "$D/tune.sh"
printf '%s\n' "$P" > "$D/profile"
chown root:wheel "$D/profile"
chmod 644 "$D/profile"
sh "$D/tune.sh"
echo "profile: $P"
echo "  cpu: epp=$(sysctl -n debug.hybridpm.epp) pl1=$(sysctl -n debug.hybridpm.pl1_mw) pl2=$(sysctl -n debug.hybridpm.pl2_mw) eet_off=$(sysctl -n debug.hybridpm.eet_off)"
echo "  gpu: slpc_max=$(sysctl -n debug.intelxe.slpc_max) slpc_min=$(sysctl -n debug.intelxe.slpc_min) slpc_profile=$(sysctl -n debug.intelxe.slpc_profile) disp_boost=$(sysctl -n debug.intelxe.disp_boost)"
