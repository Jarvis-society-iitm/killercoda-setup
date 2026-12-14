#!/usr/bin/env bash
if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated."
    exit 1
fi

if [ ! -x /root/w5s1_lab/greet.sh ] || [ ! -f /root/w5s1_lab/greet_out.txt ]; then
    echo "Expected executable greet.sh and greet_out.txt."
    exit 1
fi

if ! grep -q "Hello, Sam" /root/w5s1_lab/greet_out.txt; then
    echo "Expected greet_out.txt to contain 'Hello, Sam'."
    exit 1
fi

if [ ! -x /root/w5s1_lab/calc.sh ] || [ ! -f /root/w5s1_lab/calc_out.txt ]; then
    echo "Expected executable calc.sh and calc_out.txt."
    exit 1
fi

if ! grep -q "Sum: 15" /root/w5s1_lab/calc_out.txt || ! grep -q "Difference: 5" /root/w5s1_lab/calc_out.txt || ! grep -q "Product: 50" /root/w5s1_lab/calc_out.txt; then
    echo "Expected calc_out.txt to show Sum: 15, Difference: 5, Product: 50."
    exit 1
fi

echo "Task 2 verified successfully!"
exit 0
