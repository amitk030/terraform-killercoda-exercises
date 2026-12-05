#!/bin/bash
apt-get install -y unzip wget -qq 2>/dev/null
TERRAFORM_VERSION="1.9.8"
wget -q "https://releases.hashicorp.com/terraform/${TERRAFORM_VERSION}/terraform_${TERRAFORM_VERSION}_linux_amd64.zip" -O /tmp/terraform.zip
unzip -q /tmp/terraform.zip -d /tmp
mv /tmp/terraform /usr/local/bin/terraform
rm /tmp/terraform.zip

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
