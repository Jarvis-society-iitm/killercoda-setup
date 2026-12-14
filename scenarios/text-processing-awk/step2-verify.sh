#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
grep -q "WidgetA" /root/w6s1_lab/csv_col1.txt || { echo "Expected WidgetA in csv_col1.txt"; exit 1; }
grep -q "Alice,Sales" /root/w6s1_lab/dept_csv.txt || { echo "Expected Alice,Sales in dept_csv.txt"; exit 1; }
echo "Task 1 verified!"
exit 0
