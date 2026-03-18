#!/bin/bash
set -e

# Update system
sudo apt-get update
sudo apt-get upgrade -y

# Install Node.js and npm
curl -fsSL https://deb.nodesource.com/setup_18.x | sudo -E bash -
sudo apt-get install -y nodejs

# Install PM2 for process management
sudo npm install -g pm2

# Create application directory
sudo mkdir -p /var/www/server-2025
sudo chown -R ubuntu:ubuntu /var/www/server-2025

# Install Git
sudo apt-get install -y git

echo "EC2 instance initialized successfully!"