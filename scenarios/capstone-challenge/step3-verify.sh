#!/usr/bin/env bash
# Challenge 2 Verification: Trace the Intrusion

if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated. Please complete Step 1."
    exit 1
fi

fail() {
    echo "$1"
    exit 1
}

# Lead 1: attacker IP
LOG="/var/log/auth-week.log"
[ -f "$LOG" ] || fail "$LOG is missing — the challenge environment seems broken, do not delete log files."

EXPECTED_IP=$(grep -oE '[0-9]{1,3}(\.[0-9]{1,3}){3}' "$LOG" | sort | uniq -c | sort -rn | head -n1 | awk '{print $2}')

[ -f /tmp/.attacker_ip ] || fail "/tmp/.attacker_ip not found. Save the attacker's IP there."
GOT_IP=$(tr -d '[:space:]' < /tmp/.attacker_ip)
[ "$GOT_IP" = "$EXPECTED_IP" ] || fail "/tmp/.attacker_ip does not contain the right IP address. Keep investigating $LOG."

# Lead 2: hidden flag
SRC_FLAG=$(find /srv -type f -name flag.txt 2>/dev/null | head -n1)
[ -n "$SRC_FLAG" ] || fail "flag.txt seems to be missing from under /srv — did you move or delete it instead of copying?"

[ -f /tmp/.found_flag ] || fail "/tmp/.found_flag not found. Copy the flag file's contents there."
if ! diff -q "$SRC_FLAG" /tmp/.found_flag >/dev/null 2>&1; then
    fail "/tmp/.found_flag does not match the flag file you were supposed to find."
fi

echo "Challenge 2 complete — both leads traced successfully."
exit 0
