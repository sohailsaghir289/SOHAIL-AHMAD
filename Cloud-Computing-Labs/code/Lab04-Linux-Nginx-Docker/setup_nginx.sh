#!/bin/bash
# Lab 04 - host Nginx deployment (Sohail Saghir). Run from this folder on Ubuntu.
set -e
cd "$(dirname "$0")"

sudo apt update
sudo apt install nginx -y
sudo systemctl enable --now nginx

# Task 7 - default web root
sudo cp -r website/* /var/www/html/

# Task 8 - custom directory + server block
sudo mkdir -p /var/www/cloudsite
sudo cp website/index.html /var/www/cloudsite/
sudo cp nginx/cloudsite.conf /etc/nginx/sites-available/cloudsite
sudo ln -sf /etc/nginx/sites-available/cloudsite /etc/nginx/sites-enabled/cloudsite

# Task 17 - CloudPortal
sudo mkdir -p /var/www/cloudportal
sudo cp cloudportal/*.html /var/www/cloudportal/
sudo cp cloudportal/cloudportal.conf /etc/nginx/sites-available/cloudportal
sudo ln -sf /etc/nginx/sites-available/cloudportal /etc/nginx/sites-enabled/cloudportal

sudo chown -R www-data:www-data /var/www/cloudsite /var/www/cloudportal
sudo chmod -R 755 /var/www/cloudsite /var/www/cloudportal
sudo rm -f /etc/nginx/sites-enabled/default

sudo nginx -t
sudo systemctl reload nginx

# Task 9 - tests
curl -s -H 'Host: cloudsite.local' http://127.0.0.1 | grep h1
for p in "" about.html contact.html; do
  curl -s -H 'Host: cloudportal.local' "http://127.0.0.1/$p" | grep h1
done
sudo tail -5 /var/log/nginx/access.log
