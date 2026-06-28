#!/bin/bash
cd /root/tf-vars 2>/dev/null || { echo "ERROR: /root/tf-vars not found"; exit 1; }

if [ ! -f .terraform.lock.hcl ]; then
  echo "ERROR: terraform init has not been run"
  exit 1
fi

if [ ! -f terraform.tfstate ]; then
  echo "ERROR: terraform apply has not been run"
  exit 1
fi

# Check that a local_file resource is in state
if terraform state list 2>/dev/null | grep -q "local_file"; then
  exit 0
else
  echo "ERROR: local_file resource not found in state"
  exit 1
fi
