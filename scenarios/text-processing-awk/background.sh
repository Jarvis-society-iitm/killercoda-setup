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
echo "text-processing-awk" > /root/.jarvis/lab_slug && chmod 600 /root/.jarvis/lab_slug
rm -f /root/.jarvis/*.sh 2>/dev/null || true

mkdir -p /root/w6s1_lab
cat << 'EMPEOF' > /root/w6s1_lab/employees.txt
Alice   Sales   52000   4
Bob     IT      65000   2
Charlie Sales   48000   1
Diana   HR      55000   6
Evan    IT      70000   8
Fiona   HR      51000   3
EMPEOF

cat << 'CSVEOF' > /root/w6s1_lab/sales.csv
WidgetA,150,2023-01
WidgetB,200,2023-02
CSVEOF

touch /tmp/.background_finished
