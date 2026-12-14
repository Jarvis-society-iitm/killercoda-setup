#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
grep -q "index.html page used 3072 bytes" /root/w6s2_lab/final_report.txt || { echo "Expected 'index.html page used 3072 bytes' in final_report.txt"; exit 1; }
grep -q "about.html page used 1024 bytes" /root/w6s2_lab/final_report.txt || { echo "Expected 'about.html page used 1024 bytes' in final_report.txt"; exit 1; }
echo "Task 3 verified!"
exit 0
