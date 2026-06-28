#!/bin/bash
# Wait for background setup
timeout=60
while [ ! -f /tmp/terraform_ready ] && [ $timeout -gt 0 ]; do
  sleep 2
  timeout=$((timeout - 2))
done

if [ ! -f /root/tf-state/terraform.tfstate ]; then
  echo "ERROR: terraform.tfstate not found. Background setup may still be running."
  exit 1
fi

RESOURCE_COUNT=$(python3 -c "
import json
with open('/root/tf-state/terraform.tfstate') as f:
    s = json.load(f)
print(len(s['resources']))
" 2>/dev/null)

if [ "$RESOURCE_COUNT" -ge 3 ] 2>/dev/null; then
  exit 0
else
  echo "ERROR: State file should have at least 3 resources, found: $RESOURCE_COUNT"
  exit 1
fi
