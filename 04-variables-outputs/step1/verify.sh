#!/bin/bash
cd /root/tf-vars 2>/dev/null || { echo "ERROR: /root/tf-vars not found"; false; }

if [ ! -f .terraform.lock.hcl ]; then
  echo "ERROR: terraform init has not been run"
  false
fi

if [ ! -f terraform.tfstate ]; then
  echo "ERROR: terraform apply has not been run"
  false
fi

# Check that a local_file resource is in state
if terraform state list 2>/dev/null | grep -q "local_file"; then
  true
else
  echo "ERROR: local_file resource not found in state"
  false
fi
