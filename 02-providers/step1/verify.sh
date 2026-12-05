#!/bin/bash
_check() {
  if [ ! -f /root/tf-providers/.terraform.lock.hcl ]; then
    echo "ERROR: Lock file not found. Run 'terraform init' inside /root/tf-providers"
    return 1
  fi
  if ! grep -q "hashicorp/random" /root/tf-providers/.terraform.lock.hcl; then
    echo "ERROR: hashicorp/random not found in lock file"
    return 1
  fi
}
_check
