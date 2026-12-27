#!/usr/bin/env bash
# Launch the stick finisher detached; returns immediately, log + verification separate.
LOG=/home/wangyu/src/hp-xegfx/work/finish-stick.log
: > "$LOG"
chmod 666 "$LOG"
setsid nohup bash /home/wangyu/src/hp-xegfx/scripts/finish-stick-offline.sh >> "$LOG" 2>&1 < /dev/null &
echo "launched pid $! -> log: $LOG"
