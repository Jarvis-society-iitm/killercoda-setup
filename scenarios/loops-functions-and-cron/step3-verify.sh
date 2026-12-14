#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -f /root/w5s2_lab/is_dir_out.txt ] || ! grep -q "Status: 0" /root/w5s2_lab/is_dir_out.txt; then
    echo "Expected is_dir_out.txt to contain 'Status: 0'."
    exit 1
fi

if [ ! -x /root/w5s2_lab/even_odd.sh ] || [ ! -f /root/w5s2_lab/even_odd_out.txt ]; then
    echo "Expected executable even_odd.sh and even_odd_out.txt."
    exit 1
fi

if ! grep -q "1 is Odd" /root/w5s2_lab/even_odd_out.txt || ! grep -q "2 is Even" /root/w5s2_lab/even_odd_out.txt || ! grep -q "3 is Odd" /root/w5s2_lab/even_odd_out.txt; then
    echo "Expected even_odd_out.txt to contain 1 is Odd, 2 is Even, 3 is Odd."
    exit 1
fi

echo "Task 2 verified successfully!"
exit 0
