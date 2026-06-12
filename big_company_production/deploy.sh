#!/bin/bash
# Automated System Update and Deployment Script
# Managed by DevOps Team

echo "[+] Starting system update..."
sudo apt-get update -y && sudo apt-get upgrade -y

echo "[+] Cleaning up obsolete packages..."
sudo apt-get autoremove -y && sudo apt-get clean

echo "[+] Checking service status..."
systemctl status nginx --no-pager

echo "[+] Deployment completed successfully at $(date)"
