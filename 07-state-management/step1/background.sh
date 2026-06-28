#!/bin/bash
apt-get update -qq
apt-get install -y gnupg software-properties-common curl 2>/dev/null
curl -fsSL https://apt.releases.hashicorp.com/gpg | gpg --dearmor -o /usr/share/keyrings/hashicorp-archive-keyring.gpg
echo "deb [signed-by=/usr/share/keyrings/hashicorp-archive-keyring.gpg] https://apt.releases.hashicorp.com $(lsb_release -cs) main" \
  > /etc/apt/sources.list.d/hashicorp.list
apt-get update -qq
apt-get install -y terraform 2>/dev/null

mkdir -p /root/tf-state

cat > /root/tf-state/main.tf << 'EOF'
terraform {
  required_providers {
    local  = { source = "hashicorp/local", version = "~> 2.0" }
    random = { source = "hashicorp/random", version = "~> 3.5" }
  }
}

resource "random_string" "id" {
  length  = 6
  special = false
  upper   = false
}

resource "local_file" "alpha" {
  filename = "/tmp/state-alpha.txt"
  content  = "Resource alpha - ID: ${random_string.id.result}"
}

resource "local_file" "beta" {
  filename = "/tmp/state-beta.txt"
  content  = "Resource beta"
}

resource "local_file" "gamma" {
  filename = "/tmp/state-gamma.txt"
  content  = "Resource gamma"
}
EOF

cd /root/tf-state
terraform init -input=false 2>/dev/null
terraform apply -auto-approve 2>/dev/null
touch /tmp/terraform_ready
