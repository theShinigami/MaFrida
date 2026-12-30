#!/system/bin/sh

# Action button: show the frida server logs

MODDIR=${0%/*}
LOG_FILE="$MODDIR/nohup.out"
LOG_LINES=30


echo "- Frida server logs (last $LOG_LINES lines)"

if [ -s "$LOG_FILE" ]; then
    tail -n $LOG_LINES "$LOG_FILE"
else
    echo "  (no output yet)"
fi;
