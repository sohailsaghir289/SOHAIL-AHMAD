#!/bin/bash
# Lab 04 - Docker deployment (Sohail Saghir). Run from this folder.
set -e
cd "$(dirname "$0")"

# Tasks 11-12
sudo docker build -t cloudlab04-nginx ./docker-site
sudo docker rm -f cloudlab04-web >/dev/null 2>&1 || true
sudo docker run -d --name cloudlab04-web -p 8080:80 cloudlab04-nginx

# Task 17 - CloudPortal image
sudo docker build -t cloudportal:v1 ./cloudportal
sudo docker rm -f cloudportal >/dev/null 2>&1 || true
sudo docker run -d --name cloudportal -p 8081:80 cloudportal:v1

sudo docker images | grep -E "cloudlab04|cloudportal"
sudo docker ps
sleep 2
curl -s http://localhost:8080 | grep h1
curl -s http://localhost:8081/about.html | grep h1

# Task 13-14 (manual):
#   sudo docker logs cloudlab04-web
#   sudo docker exec -it cloudlab04-web /bin/sh
#   sudo docker stop cloudlab04-web && sudo docker rm cloudlab04-web
