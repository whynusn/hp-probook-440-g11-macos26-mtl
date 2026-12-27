#!/usr/bin/env bash
LOG=/home/wangyu/src/hp-xegfx/work/repair-stick.log
: > "$LOG"
chmod 666 "$LOG"
setsid nohup bash /home/wangyu/src/hp-xegfx/scripts/repair-stick-dmg.sh >> "$LOG" 2>&1 < /dev/null &
echo "launched pid $! -> log: $LOG"
