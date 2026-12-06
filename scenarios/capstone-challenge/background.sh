#!/usr/bin/env bash
# ==============================================================================
# Background initialization script for Killercoda
# Scenario: capstone-challenge (Final Assessment)
# ==============================================================================
set -e

# Update packages and install dependencies
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq >/dev/null 2>&1 || true
apt-get install -y -qq gcc curl jq tree sudo nano vim >/dev/null 2>&1 || true

# Create demo student user and ops group used by the challenge tasks
groupadd -f ops 2>/dev/null || true
if ! id student >/dev/null 2>&1; then
    useradd -m -s /bin/bash student
fi

# Compile the secure stripped CLI binary
if [ -f "/tmp/club-cli.c" ]; then
    gcc -O2 -s /tmp/club-cli.c -o /usr/local/bin/club-cli
    rm -f /tmp/club-cli.c
else
    curl -fsSL https://jarvis-linux-club.vercel.app/killercoda/setup.sh | bash
fi

# Point club-gate, club-submit, and club-login to the compiled binary
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-gate
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-submit
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-login
chmod 755 /usr/local/bin/club-cli

# Secure session directory and store the scenario slug
mkdir -p /root/.jarvis
chmod 700 /root/.jarvis
echo "capstone-challenge" > /root/.jarvis/lab_slug
chmod 600 /root/.jarvis/lab_slug
rm -f /root/.jarvis/*.sh 2>/dev/null || true

# ------------------------------------------------------------------------------
# Challenge 1 setup: /opt/vault with deliberately wrong permissions/ownership
# ------------------------------------------------------------------------------
mkdir -p /opt/vault/public /opt/vault/restricted /opt/vault/keys /opt/vault/scripts

printf 'Vault hours: Mon-Fri 9am-5pm. Contact security@jarvisclub.local for access requests.\n' > /opt/vault/public/notice.txt
chown root:root /opt/vault/public/notice.txt
chmod 644 /opt/vault/public/notice.txt

printf 'employee_id,salary\n1001,54000\n1002,61000\n' > /opt/vault/restricted/payroll.csv
chown root:root /opt/vault/restricted/payroll.csv
chmod 666 /opt/vault/restricted/payroll.csv
chmod 777 /opt/vault/restricted

printf -- '-----BEGIN MASTER KEY-----\nJARVIS-CAPSTONE-KEY-9f8e7d\n-----END MASTER KEY-----\n' > /opt/vault/keys/master.key
chown root:root /opt/vault/keys/master.key
chmod 644 /opt/vault/keys/master.key

# ------------------------------------------------------------------------------
# Challenge 2 setup: a brute-force auth log with one standout offender IP
# ------------------------------------------------------------------------------
ATTACKER_IP="10.13.37.66"
: > /var/log/auth-week.log

for ip in 192.168.1.5 192.168.1.9 172.16.0.44 203.0.113.7; do
    for i in 1 2 3; do
        echo "Nov 2$i 0$i:1$i:0$i sshd[$((RANDOM % 9000 + 1000))]: Accepted password for root from $ip port 5$i$i ssh2" >> /var/log/auth-week.log
    done
    for i in 1 2; do
        echo "Nov 2$i 0$i:2$i:0$i sshd[$((RANDOM % 9000 + 1000))]: Failed password for invalid user admin from $ip port 4$i$i ssh2" >> /var/log/auth-week.log
    done
done

for i in $(seq 1 23); do
    echo "Nov 24 03:$((10 + i % 50)):0$((i % 9)) sshd[$((RANDOM % 9000 + 1000))]: Failed password for invalid user root from $ATTACKER_IP port 6$((1000 + i)) ssh2" >> /var/log/auth-week.log
done

shuf -o /var/log/auth-week.log /var/log/auth-week.log 2>/dev/null || true

# ------------------------------------------------------------------------------
# Challenge 2 setup: a flag file buried somewhere under /srv
# ------------------------------------------------------------------------------
mkdir -p "/srv/data/reports/2024/Q3/archive/.cache/tmp"
printf 'JARVIS{capstone_flag_f1nd_th3_n33dle}\n' > "/srv/data/reports/2024/Q3/archive/.cache/tmp/flag.txt"
chmod 644 "/srv/data/reports/2024/Q3/archive/.cache/tmp/flag.txt"

# Signal ready for foreground.sh
touch /tmp/.background_finished
