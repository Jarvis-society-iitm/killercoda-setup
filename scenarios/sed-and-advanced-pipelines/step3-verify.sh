#!/usr/bin/env bash
[ -f /tmp/.jarvis_unlocked ] || { echo "Not authenticated."; exit 1; }
[ "$(wc -l < /root/w6s2_lab/cleaned_notes.txt | tr -d '[:space:]')" = "4" ] || { echo "Expected 4 lines in cleaned_notes.txt"; exit 1; }
[ -f /root/w6s2_lab/notes_edit.txt.bak ] || { echo "Expected notes_edit.txt.bak backup"; exit 1; }
grep -q "Check the server." /root/w6s2_lab/notes_edit.txt || { echo "Expected 'Check the server.' in notes_edit.txt"; exit 1; }
echo "Task 2 verified!"
exit 0
