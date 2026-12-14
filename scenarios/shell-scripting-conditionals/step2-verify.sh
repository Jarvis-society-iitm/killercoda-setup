#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -f "/root/w5s1_lab/my notes.txt" ]; then
    echo "Expected '/root/w5s1_lab/my notes.txt' (created with touch \"\$file\")."
    exit 1
fi

if [ -f "/root/w5s1_lab/my" ] || [ -f "/root/w5s1_lab/notes.txt" ]; then
    echo "Please remove the unquoted 'my' and 'notes.txt' files."
    exit 1
fi

if [ ! -x /root/w5s1_lab/sys_info.sh ] || [ ! -f /root/w5s1_lab/sys_info.txt ]; then
    echo "Expected executable /root/w5s1_lab/sys_info.sh and output /root/w5s1_lab/sys_info.txt."
    exit 1
fi

if ! grep -q "Today is " /root/w5s1_lab/sys_info.txt; then
    echo "Expected sys_info.txt to contain 'Today is ...'."
    exit 1
fi

echo "Task 1 verified successfully!"
exit 0
