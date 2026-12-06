#!/usr/bin/env bash
# Challenge 1 Verification: Lock Down the Vault

if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated. Please complete Step 1."
    exit 1
fi

VAULT="/opt/vault"
KEY="$VAULT/keys/master.key"
PAYROLL="$VAULT/restricted/payroll.csv"
RESTRICTED_DIR="$VAULT/restricted"
NOTICE="$VAULT/public/notice.txt"

fail() {
    echo "$1"
    exit 1
}

for p in "$KEY" "$PAYROLL" "$RESTRICTED_DIR" "$NOTICE"; do
    [ -e "$p" ] || fail "Expected $p to still exist, but it's missing."
done

# 1. master.key: owner-only read/write, nothing for group or others
KEY_PERM=$(stat -c "%a" "$KEY")
KEY_OWNER=$(stat -c "%U" "$KEY")
[ "$KEY_OWNER" = "root" ] || fail "$KEY should still be owned by root (found: $KEY_OWNER)."
[ "$KEY_PERM" = "600" ] || fail "$KEY is not locked down to owner-only read/write (found mode: $KEY_PERM)."

# 2. payroll.csv: student:ops, owner rw, group r, others none
PAYROLL_PERM=$(stat -c "%a" "$PAYROLL")
PAYROLL_OWNER=$(stat -c "%U" "$PAYROLL")
PAYROLL_GROUP=$(stat -c "%G" "$PAYROLL")
[ "$PAYROLL_OWNER" = "student" ] || fail "$PAYROLL should be owned by 'student' (found: $PAYROLL_OWNER)."
[ "$PAYROLL_GROUP" = "ops" ] || fail "$PAYROLL's group should be 'ops' (found: $PAYROLL_GROUP)."
[ "$PAYROLL_PERM" = "640" ] || fail "$PAYROLL's permissions are wrong (found mode: $PAYROLL_PERM). Owner should read/write, group read-only, others nothing."

# 3. restricted dir: student:ops, owner+group can enter/list, others locked out
DIR_PERM=$(stat -c "%a" "$RESTRICTED_DIR")
DIR_OWNER=$(stat -c "%U" "$RESTRICTED_DIR")
DIR_GROUP=$(stat -c "%G" "$RESTRICTED_DIR")
[ "$DIR_OWNER" = "student" ] || fail "$RESTRICTED_DIR should be owned by 'student' (found: $DIR_OWNER)."
[ "$DIR_GROUP" = "ops" ] || fail "$RESTRICTED_DIR's group should be 'ops' (found: $DIR_GROUP)."
if [[ ! "$DIR_PERM" =~ ^[57][57]0$ ]]; then
    fail "$RESTRICTED_DIR's permissions are wrong (found mode: $DIR_PERM). Owner and group both need to enter AND list it; others need nothing."
fi

# 4. notice.txt: untouched, still world-readable
EXPECTED_NOTICE="Vault hours: Mon-Fri 9am-5pm. Contact security@jarvisclub.local for access requests."
ACTUAL_NOTICE=$(cat "$NOTICE" 2>/dev/null)
[ "$ACTUAL_NOTICE" = "$EXPECTED_NOTICE" ] || fail "$NOTICE's contents were modified. It should have been left alone."
NOTICE_PERM=$(stat -c "%a" "$NOTICE")
NOTICE_OTHERS=${NOTICE_PERM: -1}
if (( (NOTICE_OTHERS & 4) == 0 )); then
    fail "$NOTICE is no longer world-readable, but it should stay public."
fi

echo "Challenge 1 complete — the vault is locked down correctly."
exit 0
