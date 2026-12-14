#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -x /root/w5s1_lab/check_user.sh ] || [ ! -f /root/w5s1_lab/check_out.txt ]; then
    echo "Expected executable check_user.sh and check_out.txt."
    exit 1
fi

if [ "$(wc -l < /root/w5s1_lab/check_out.txt | tr -d '[:space:]')" != "3" ]; then
    echo "Expected check_out.txt to have 3 lines."
    exit 1
fi

if [ ! -x /root/w5s1_lab/dispatcher.sh ] || [ ! -f /root/w5s1_lab/dispatch_out.txt ]; then
    echo "Expected executable dispatcher.sh and dispatch_out.txt."
    exit 1
fi

if ! grep -q "Running system update" /root/w5s1_lab/dispatch_out.txt; then
    echo "Expected dispatch_out.txt to contain 'Running system update...'."
    exit 1
fi

echo "Task 3 verified successfully!"
exit 0
