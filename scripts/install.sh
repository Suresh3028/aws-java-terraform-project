#!/bin/bash
apt update -y

# Java & Maven
apt install openjdk-17-jdk maven nginx tomcat9 -y

systemctl enable tomcat9
systemctl start tomcat9
systemctl enable nginx
systemctl start nginx

# Nginx reverse proxy
cat <<EOF > /etc/nginx/sites-enabled/default
server {
  listen 80;
  location / {
    proxy_pass http://54.158.192.195:8080;
  }
}
EOF

systemctl restart nginx
