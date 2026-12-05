#!/bin/bash
_check() {
  cd /root/tf-vars 2>/dev/null || { echo "ERROR: /root/tf-vars not found"; return 1; }
  if [ ! -f .terraform.lock.hcl ]; then
    echo "ERROR: terraform init has not been run"
    return 1
  fi
  if [ ! -f terraform.tfstate ]; then
    echo "ERROR: terraform apply has not been run"
    return 1
  fi
  if ! terraform state list 2>/dev/null | grep -q "local_file"; then
    echo "ERROR: local_file resource not found in state"
    return 1
  fi
}
_check
