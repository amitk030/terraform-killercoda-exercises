#!/bin/bash
if [ ! -f /root/tf-providers/.terraform.lock.hcl ]; then
  echo "ERROR: Lock file not found. Run 'terraform init' inside /root/tf-providers"
  exit 1
fi

if grep -q "hashicorp/random" /root/tf-providers/.terraform.lock.hcl; then
  exit 0
else
  echo "ERROR: hashicorp/random not found in lock file"
  exit 1
fi
