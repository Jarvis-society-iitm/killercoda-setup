#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
grep -q "52000.00" /root/w6s1_lab/formatted_report.txt || { echo "Expected 52000.00 in formatted_report.txt"; exit 1; }
grep -q "IT 135000" /root/w6s1_lab/dept_totals.txt || { echo "Expected IT 135000 in dept_totals.txt"; exit 1; }
grep -q "Alice 52000" /root/w6s1_lab/sales_only.txt || { echo "Expected Alice 52000 in sales_only.txt"; exit 1; }
echo "Task 3 verified!"
exit 0
