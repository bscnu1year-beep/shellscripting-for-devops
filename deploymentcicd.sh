#!/bin/bash 

REPO_PATH="/var/www/html"

echo "Deploying latest changes..."
cd "$REPO_PATH" || exit 1

# pull the latest code 
git pull origin main 

# restart the application service
sudo systemctl restart apache2

echo "Deployment finished successfully"

