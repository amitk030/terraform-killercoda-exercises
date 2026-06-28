#!/bin/bash
apt-get update -qq
apt-get install -y gnupg software-properties-common curl 2>/dev/null
curl -fsSL https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
  > /etc/apt/sources.list.d/hashicorp.list
apt-get update -qq
apt-get install -y terraform 2>/dev/null

mkdir -p /root/tf-import

# Create a file "outside of Terraform" — simulating pre-existing infrastructure
echo "This file was created manually, not by Terraform." > /tmp/pre-existing.txt

touch /tmp/terraform_installed
