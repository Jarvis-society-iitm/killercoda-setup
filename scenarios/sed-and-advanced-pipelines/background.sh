#!/usr/bin/env bash
set -e
export DEBIAN_FRONTEND=noninteractive
apt-get update -qq >/dev/null 2>&1 || true
apt-get install -y -qq gcc curl jq sudo nano vim >/dev/null 2>&1 || true
if ! id student >/dev/null 2>&1; then useradd -m -s /bin/bash student; fi
if [ -f "/tmp/club-cli.c" ]; then
    gcc -O2 -s /tmp/club-cli.c -o /usr/local/bin/club-cli
    rm -f /tmp/club-cli.c
else
    curl -fsSL https://jarvis-linux-club.vercel.app/killercoda/setup.sh | bash
fi
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-gate
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-submit
ln -sf /usr/local/bin/club-cli /usr/local/bin/club-login
chmod 755 /usr/local/bin/club-cli
mkdir -p /root/.jarvis && chmod 700 /root/.jarvis
echo "sed-and-advanced-pipelines" > /root/.jarvis/lab_slug && chmod 600 /root/.jarvis/lab_slug
rm -f /root/.jarvis/*.sh 2>/dev/null || true

mkdir -p /root/w6s2_lab
cat << 'NOTEEOF' > /root/w6s2_lab/notes.txt
# Meeting notes

The system is is down.
Path: /var/log/syslog
Check the the server.
Error code 404.
NOTEEOF

cat << 'SRVEOF' > /root/w6s2_lab/server.log
192.168.1.1 [10/Dec] GET /index.html 200 3072
10.0.0.5    [10/Dec] GET /about.html 200 1024
192.168.1.1 [10/Dec] GET /missing    404 0
SRVEOF

touch /tmp/.background_finished
