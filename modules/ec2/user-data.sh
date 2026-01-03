#!/bin/bash
# User data script for EC2 instances

set -e

# Update system
yum update -y

# Install dependencies
yum install -y docker git

# Start Docker
systemctl start docker
systemctl enable docker

# Add ec2-user to docker group
usermod -a -G docker ec2-user

# Create simple web application
mkdir -p /opt/app
cat > /opt/app/index.html << 'HTML'
<!DOCTYPE html>
<html>
<head>
    <title>${environment} Environment</title>
</head>
<body>
    <h1>Welcome to ${environment} Environment</h1>
    <p>This instance is managed by Terraform</p>
</body>
</html>
HTML

# Run nginx container
docker run -d \
  --name web \
  --restart always \
  -p 80:80 \
  -v /opt/app:/usr/share/nginx/html:ro \
  nginx:alpine

echo "Setup complete"
