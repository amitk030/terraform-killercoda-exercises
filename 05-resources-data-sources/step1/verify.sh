#!/bin/bash
_check() {
  cd /root/tf-resources 2>/dev/null || { echo "ERROR: /root/tf-resources not found"; return 1; }
  STATE=$(terraform state list 2>/dev/null)
  if ! echo "$STATE" | grep -q "local_file.config" || \
     ! echo "$STATE" | grep -q "local_file.replicas\[0\]"; then
    echo "ERROR: Expected local_file.config and local_file.replicas[0] in state"
    echo "Current state: $STATE"
    return 1
  fi
}
_check
