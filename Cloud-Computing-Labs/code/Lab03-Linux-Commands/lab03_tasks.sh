#!/bin/bash
# Lab 03 hands-on tasks - Sohail Saghir
# Usage: bash lab03_tasks.sh     (Task 1 = ssh, Task 10 = cloud_cli.sh)

line() { echo; echo "========== $1 =========="; }

line "Task 1 - identity"
whoami
hostname

line "Task 2 - directory structure"
mkdir -p ~/project/{src,logs,backup}
ls ~/project

line "Task 3 - files + ls -la"
touch ~/project/src/{app.py,config.yaml,.env}
ls -la ~/project/src

line "Task 4 - deploy.sh"
cd ~/project
echo 'echo "Deploying app on $(hostname) at $(date)"' > deploy.sh
ls -l deploy.sh
chmod +x deploy.sh
ls -l deploy.sh
./deploy.sh

line "Task 5 - download + compress"
cd ~/project/backup
curl -sO https://raw.githubusercontent.com/git/git/master/README.md
ls -lh README.md
tar -czvf sample.tar.gz README.md
ls -lh

line "Task 6 - top memory process"
ps aux --sort=-%mem | head -5

line "Task 7 - count errors in system log"
if [ -f /var/log/syslog ]; then
  grep -i "error" /var/log/syslog | wc -l
else
  journalctl -p err --no-pager 2>/dev/null | wc -l
fi

line "Task 8 - disk usage"
df -h
du -sh ~

line "Task 9 - new user in sudo group"
sudo useradd -m sohail 2>/dev/null || echo "user sohail already exists"
sudo usermod -aG sudo sohail
id sohail

line "Task 11 - nginx in Docker on 8080"
if command -v docker >/dev/null; then
  sudo docker rm -f web >/dev/null 2>&1
  sudo docker run -d --name web -p 8080:80 nginx
  sudo docker ps
  sleep 2
  curl -I http://localhost:8080
else
  echo "Docker not installed: sudo apt install docker.io -y"
fi

echo; echo "All Lab 03 tasks finished."
