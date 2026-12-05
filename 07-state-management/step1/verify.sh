#!/bin/bash
_check() {
  timeout=60
  while [ ! -f /tmp/terraform_ready ] && [ $timeout -gt 0 ]; do
    sleep 2
    timeout=$((timeout - 2))
  done
  if [ ! -f /root/tf-state/terraform.tfstate ]; then
    echo "ERROR: terraform.tfstate not found. Background setup may still be running."
    return 1
  fi
  RESOURCE_COUNT=$(python3 -c "
import json
with open('/root/tf-state/terraform.tfstate') as f:
    s = json.load(f)
print(len(s['resources']))
" 2>/dev/null)
  if [ "${RESOURCE_COUNT:-0}" -lt 3 ]; then
    echo "ERROR: State file should have at least 3 resources, found: $RESOURCE_COUNT"
    return 1
  fi
}
_check
