#!/usr/bin/env bash
# Challenge 3 Verification: Automate the Response

if [ ! -f /tmp/.jarvis_unlocked ]; then
    echo "Terminal is not authenticated. Please complete Step 1."
    exit 1
fi

fail() {
    echo "$1"
    exit 1
}

SCRIPT="/opt/vault/scripts/lockdown.sh"
LINK="/usr/local/bin/lockdown"

[ -f /tmp/.attacker_ip ] || fail "/tmp/.attacker_ip is missing — complete Challenge 2 first."
ATTACKER_IP=$(tr -d '[:space:]' < /tmp/.attacker_ip)

[ -f "$SCRIPT" ] || fail "$SCRIPT not found."
[ -x "$SCRIPT" ] || fail "$SCRIPT is not executable."

SCRIPT_PERM=$(stat -c "%a" "$SCRIPT")
[ "$SCRIPT_PERM" = "700" ] || fail "$SCRIPT's permissions are wrong (found mode: $SCRIPT_PERM). Only the owner should have any access at all."

ACTUAL_OUTPUT=$(bash "$SCRIPT" 2>/dev/null)
EXPECTED_OUTPUT="BLOCKED: $ATTACKER_IP"
[ "$ACTUAL_OUTPUT" = "$EXPECTED_OUTPUT" ] || fail "Running $SCRIPT did not print exactly '$EXPECTED_OUTPUT' (got: '$ACTUAL_OUTPUT')."

[ -L "$LINK" ] || fail "$LINK should be a symbolic link, not a regular file or missing entirely."
LINK_TARGET=$(readlink -f "$LINK")
SCRIPT_REAL=$(readlink -f "$SCRIPT")
[ "$LINK_TARGET" = "$SCRIPT_REAL" ] || fail "$LINK does not point at $SCRIPT."

BASHRC="/root/.bashrc"
[ -f "$BASHRC" ] || fail "$BASHRC not found — cannot verify the variable was made permanent."
grep -Eq '^[[:space:]]*export[[:space:]]+VAULT_SECURED=("?yes"?)[[:space:]]*$' "$BASHRC" \
    || fail "VAULT_SECURED=yes was not found persisted in $BASHRC. It needs to survive new terminal sessions."

echo "=========================================================="
echo "  Capstone Challenge Completed Successfully!               "
echo "  Run 'club-submit' in your terminal to claim your XP!     "
echo "=========================================================="
exit 0
