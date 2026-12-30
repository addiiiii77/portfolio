#!/usr/bin/env bash
# Run on an Ubuntu EC2 instance. Review commands before executing.
set -euo pipefail
sudo apt-get update
sudo apt-get install -y apache2
sudo systemctl enable --now apache2
echo "Apache installed. Copy your index.html to /var/www/html/index.html"
sudo systemctl --no-pager --full status apache2
