#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
grep -q "57200" /root/w6s1_lab/raises.txt || { echo "Expected 57200 in raises.txt"; exit 1; }
grep -q "341000" /root/w6s1_lab/totals.txt || { echo "Expected 341000 in totals.txt"; exit 1; }
[ "$(wc -l < /root/w6s1_lab/senior_high.txt | tr -d '[:space:]')" = "3" ] || { echo "Expected 3 names in senior_high.txt"; exit 1; }
echo "Task 2 verified!"
exit 0
