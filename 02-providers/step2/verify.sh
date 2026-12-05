#!/bin/bash
cd /root/tf-providers
# Verify lock file exists and has been updated (contains hashicorp/random)
if [ ! -f .terraform.lock.hcl ]; then
  echo "ERROR: Lock file missing"
  false
fi

# Verify terraform providers command works
terraform providers 2>/dev/null | grep -q "hashicorp/random"
if [ $? -eq 0 ]; then
  true
else
  echo "ERROR: hashicorp/random provider not found. Ensure terraform init ran successfully."
  false
fi
