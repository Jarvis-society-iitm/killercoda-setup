#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -f /root/.bashrc.bak ]; then
    echo "Expected ~/.bashrc.bak backup file."
    exit 1
fi

if [ ! -x /root/bin/filechecker ]; then
    echo "Expected executable /root/bin/filechecker."
    exit 1
fi

if ! grep -q 'HOME/bin' /root/.bashrc; then
    echo "Expected ~/.bashrc to add \$HOME/bin to PATH."
    exit 1
fi

if [ ! -f /root/w5s2_lab/filechecker_out.txt ] || ! grep -q "temp_data.txt - OK" /root/w5s2_lab/filechecker_out.txt; then
    echo "Expected filechecker_out.txt to show 'temp_data.txt - OK'."
    exit 1
fi

echo "Task 3 verified successfully!"
exit 0
