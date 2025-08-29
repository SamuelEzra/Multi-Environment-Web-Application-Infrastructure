#!/bin/bash

# Update system
apt-get update
apt-get upgrade -y

# Install Nginx
apt-get install -y nginx

# Create web directory
mkdir -p /var/www/html

# Get environment from Azure instance metadata (if available)
ENVIRONMENT=$(curl -H "Metadata:true" "http://169.254.169.254/metadata/instance/compute/tags?api-version=2021-02-01&format=text" 2>/dev/null | grep -o 'Environment=[^&]*' | cut -d= -f2 || echo "unknown")

# Create basic index.html
cat > /var/www/html/index.html << EOF
<!DOCTYPE html>
<html>
<head>
    <title>Welcome to \$(hostname)</title>
    <style>
        body { font-family: Arial, sans-serif; text-align: center; padding: 50px; }
        h1 { color: #333; }
    </style>
</head>
<body>
    <h1>Welcome to \$(hostname)</h1>
    <p>This is a sample web application running on Azure VMSS</p>
    <p>Environment: $ENVIRONMENT</p>
    <p>Server IP: \$(hostname -I | awk '{print \$1}')</p>
    <p>Timestamp: \$(date)</p>
</body>
</html>
EOF

# Configure Nginx
cat > /etc/nginx/sites-available/default << EOF
server {
    listen 80;
    server_name _;
    root /var/www/html;
    index index.html;

    location / {
        try_files \$uri \$uri/ =404;
    }

    location /health {
        access_log off;
        return 200 "healthy\n";
        add_header Content-Type text/plain;
    }
}
EOF

# Restart Nginx
systemctl restart nginx
systemctl enable nginx

# Create a simple health check file
echo "OK" > /var/www/html/health

# Make sure permissions are correct
chown -R www-data:www-data /var/www/html
chmod -R 755 /var/www/html

echo "Application setup completed successfully"