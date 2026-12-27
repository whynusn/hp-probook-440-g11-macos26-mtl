#!/usr/bin/env bash
LOG=/home/wangyu/src/hp-xegfx/work/fix-pkgdmg.log
: > "$LOG"
chmod 666 "$LOG"
setsid nohup bash /home/wangyu/src/hp-xegfx/scripts/fix-pkgdmg.sh >> "$LOG" 2>&1 < /dev/null &
echo "launched pid $! -> log: $LOG"
