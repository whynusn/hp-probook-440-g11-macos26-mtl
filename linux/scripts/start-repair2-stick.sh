#!/usr/bin/env bash
LOG=/home/wangyu/src/hp-xegfx/work/repair2-stick.log
: > "$LOG"
chmod 666 "$LOG"
setsid nohup bash /home/wangyu/src/hp-xegfx/scripts/repair2-stick-dmg.sh >> "$LOG" 2>&1 < /dev/null &
echo "launched pid $! -> log: $LOG"
