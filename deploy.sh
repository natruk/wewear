#!/bin/bash

# WeWear Deployment Script
# Usage: ./deploy.sh

SERVER="178.156.251.78"
USER="root"
REMOTE_PATH="/var/www/wewear"

echo "=== WeWear Deployment ==="
echo ""
echo "Step 1: Copying files to server..."

# Create directory on server and copy files
ssh ${USER}@${SERVER} "mkdir -p ${REMOTE_PATH}"

# Copy website files
scp -r index.html swap.html styles.css ${USER}@${SERVER}:${REMOTE_PATH}/

echo ""
echo "Step 2: Setting up nginx..."

# Copy nginx config and enable site
scp nginx.conf ${USER}@${SERVER}:/etc/nginx/sites-available/wewear
ssh ${USER}@${SERVER} "ln -sf /etc/nginx/sites-available/wewear /etc/nginx/sites-enabled/wewear && nginx -t && systemctl reload nginx"

echo ""
echo "=== Deployment complete! ==="
echo "Your site should be available at: http://${SERVER}"
