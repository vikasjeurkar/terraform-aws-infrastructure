#!/bin/bash

yum update -y

# Install Docker
yum install docker -y
systemctl start docker
systemctl enable docker

# Install Nginx
amazon-linux-extras install nginx1 -y
systemctl start nginx
systemctl enable nginx

echo "Terraform Deployment Successful" > /usr/share/nginx/html/index.html