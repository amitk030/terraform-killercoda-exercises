#!/bin/bash
_check() {
  if [ ! -f /root/tf-workflow/terraform.tfstate ]; then
    echo "ERROR: terraform.tfstate not found. Run 'terraform apply tfplan' first."
    return 1
  fi
  cd /root/tf-workflow || return 1
  STATE=$(terraform state list 2>/dev/null)
  if ! echo "$STATE" | grep -q "local_file.greeting" || \
     ! echo "$STATE" | grep -q "random_pet.name"; then
    echo "ERROR: Expected resources not found in state."
    echo "Run: cd /root/tf-workflow && terraform apply tfplan"
    return 1
  fi
}
_check
