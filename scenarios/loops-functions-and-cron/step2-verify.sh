#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -f /root/w5s2_lab/logs_out.txt ] || [ "$(wc -l < /root/w5s2_lab/logs_out.txt | tr -d '[:space:]')" != "3" ]; then
    echo "Expected logs_out.txt with 3 lines (Processing a.log, b.log, c.log)."
    exit 1
fi

if [ ! -f /root/w5s2_lab/countdown_out.txt ] || [ "$(wc -l < /root/w5s2_lab/countdown_out.txt | tr -d '[:space:]')" != "10" ]; then
    echo "Expected countdown_out.txt with 10 lines (T-minus 10 down to 1)."
    exit 1
fi

if [ ! -f /root/w5s2_lab/skip_stop_out.txt ] || [ "$(wc -l < /root/w5s2_lab/skip_stop_out.txt | tr -d '[:space:]')" != "6" ]; then
    echo "Expected skip_stop_out.txt with 6 lines (1, 2, 4, 5, 6, 7)."
    exit 1
fi

if grep -q "Number: 3" /root/w5s2_lab/skip_stop_out.txt || grep -q "Number: 8" /root/w5s2_lab/skip_stop_out.txt; then
    echo "skip_stop_out.txt should skip 3 and stop before 8."
    exit 1
fi

echo "Task 1 verified successfully!"
exit 0
