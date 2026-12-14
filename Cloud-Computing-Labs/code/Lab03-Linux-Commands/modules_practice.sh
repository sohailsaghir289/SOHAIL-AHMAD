#!/bin/bash
# Modules A-H practice - Sohail Saghir

# --- A: navigation ---
pwd; ls -la; cd /var/log && cd ~
mkdir -p app/logs; touch notes.txt; cp -r app/ backup/; mv notes.txt readme.txt
tail -n 5 /var/log/syslog 2>/dev/null
find ~ -maxdepth 2 -name "*.txt"
which python3; whoami; hostname

# --- B: permissions ---
touch file.sh; ls -l file.sh
chmod u+x file.sh; chmod 755 file.sh; ls -l file.sh
umask

# --- C: text processing ---
printf "dev\ndev\nprod\n" > env.txt
grep -i "error" /var/log/syslog 2>/dev/null | head
sed 's/dev/prod/g' env.txt
sort env.txt | uniq -c
wc -l env.txt
echo "a,b,c" | cut -d',' -f1,3
echo "hello" | tr 'a-z' 'A-Z'
awk -F: '{print $1}' /etc/passwd | head -3

# --- D: processes ---
ps aux | head -5
sleep 300 & jobs; kill %1
systemctl status ssh --no-pager 2>/dev/null | head -5
uptime; free -h; uname -a

# --- E: networking ---
ping -c 4 google.com
curl -I https://www.google.com
ip addr show
ss -tulnp
dig example.com +short 2>/dev/null

# --- F: packages ---
sudo apt update && sudo apt install tree -y
dpkg -l | grep tree
tree -L 2

# --- G: disk & archives ---
df -h; du -sh ~; lsblk
tar -czvf backup.tar.gz app/
tar -xzvf backup.tar.gz -C /tmp
gzip env.txt && gunzip env.txt.gz

# --- H: users ---
sudo groupadd deploy 2>/dev/null
sudo useradd -m devuser 2>/dev/null
sudo usermod -aG sudo,deploy devuser
id devuser
