#!/bin/bash
_check() {
  cd /root/tf-providers || { echo "ERROR: /root/tf-providers not found"; return 1; }
  if [ ! -f .terraform.lock.hcl ]; then
    echo "ERROR: Lock file missing"
    return 1
  fi
  if ! terraform providers 2>/dev/null | grep -q "hashicorp/random"; then
    echo "ERROR: hashicorp/random provider not found. Ensure terraform init ran successfully."
    return 1
  fi
}
_check
