#!/bin/bash
# Verify apply happened (state file must exist with resources)
if [ ! -f /root/tf-workflow/terraform.tfstate ]; then
  echo "ERROR: terraform.tfstate not found. Run 'terraform apply tfplan' first."
  exit 1
fi

cd /root/tf-workflow
STATE=$(terraform state list 2>/dev/null)
if echo "$STATE" | grep -q "local_file.greeting" && \
   echo "$STATE" | grep -q "random_pet.name"; then
  exit 0
else
  echo "ERROR: Expected resources not found in state."
  echo "Run: cd /root/tf-workflow && terraform apply tfplan"
  exit 1
fi
