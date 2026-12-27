#!/usr/bin/env bash
LOG=/home/wangyu/src/hp-xegfx/work/repair3.log
: > "$LOG"
chmod 666 "$LOG"
setsid nohup bash /home/wangyu/src/hp-xegfx/scripts/repair3-decmpfs.sh >> "$LOG" 2>&1 < /dev/null &
echo "launched pid $! -> log: $LOG"
