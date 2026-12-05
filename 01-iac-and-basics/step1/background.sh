#!/bin/bash
# Install Terraform
apt-get install -y unzip wget -qq 2>/dev/null
TERRAFORM_VERSION="1.9.8"
wget -q "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" -O /tmp/terraform.zip
unzip -q /tmp/terraform.zip -d /tmp
mv /tmp/terraform /usr/local/bin/terraform
rm /tmp/terraform.zip

# Create the working directory
mkdir -p /root/tf-basics
cd /root/tf-basics

touch /tmp/terraform_installed
