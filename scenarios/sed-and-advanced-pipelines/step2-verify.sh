#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
grep -q "WAS WAS" /root/w6s2_lab/global_sub.txt || { echo "Expected 'WAS WAS' in global_sub.txt"; exit 1; }
grep -q "/opt/log/syslog" /root/w6s2_lab/path_sub.txt || { echo "Expected '/opt/log/syslog' in path_sub.txt"; exit 1; }
grep -q "404 is the Error code" /root/w6s2_lab/capture_out.txt || { echo "Expected '404 is the Error code' in capture_out.txt"; exit 1; }
echo "Task 1 verified!"
exit 0
