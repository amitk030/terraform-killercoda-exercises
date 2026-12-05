#!/bin/bash
_check() {
  cd /root/tf-functions 2>/dev/null || { echo "ERROR: /root/tf-functions not found"; return 1; }
  if [ ! -f terraform.tfstate ]; then
    echo "ERROR: terraform apply not run yet"
    return 1
  fi
  if [ ! -f /tmp/service-info.txt ]; then
    echo "ERROR: /tmp/service-info.txt not found or local_file not in state"
    return 1
  fi
  if ! terraform state list 2>/dev/null | grep -q "local_file"; then
    echo "ERROR: local_file not in state"
    return 1
  fi
}
_check
