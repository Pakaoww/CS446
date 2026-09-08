#!/bin/bash

# Notify the user that the process has started
echo "Downloading One Another page and configuring Nginx..."

# Define the GitHub raw repo base URL and Document Root variables
REPO="https://raw.githubusercontent.com/Pakaoww/CS446/refs/heads/W3"
DOC_ROOT="/var/www/html"

# Ensure the target directory exists (creates it safely if missing)
mkdir -p $DOC_ROOT

# Download and overwrite the Nginx configuration file
curl -sL -o /etc/nginx/nginx.conf "$REPO/nginx.conf"

# Download and overwrite the web page (index.html)
curl -sL -o $DOC_ROOT/index.html "$REPO/index.html"

# Restart Nginx service to apply the new configuration (e.g., SSI on)
systemctl restart nginx

# Notify the user that the setup is complete
echo "✅ Configuration updated successfully! You can now check your web browser."
