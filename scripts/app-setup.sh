#!/bin/bash
set -euo pipefail

export DEBIAN_FRONTEND=noninteractive

# Update packages & install dependencies
apt-get update -y
apt-get install -y nginx git wget tar

# Deploy the web application
rm -rf /var/www/html/*
git clone https://github.com/Ironhack-Archive/online-clone-amazon.git /tmp/amazon-clone
cp -r /tmp/amazon-clone/* /var/www/html/
rm -rf /tmp/amazon-clone

systemctl enable nginx
systemctl restart nginx