#!/bin/bash
if [ ! -f /root/tf-providers/.terraform.lock.hcl ]; then
  echo "ERROR: Lock file not found. Run 'terraform init' inside /root/tf-providers"
  false
fi

if grep -q "hashicorp/random" /root/tf-providers/.terraform.lock.hcl; then
  true
else
  echo "ERROR: hashicorp/random not found in lock file"
  false
fi
