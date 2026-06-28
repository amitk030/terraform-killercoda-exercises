#!/bin/bash
cd /root/tf-modules

STATE=$(terraform state list 2>/dev/null)

# Expect at least 2 for_each module instances
COUNT=$(echo "$STATE" | grep -c 'module.env_configs\[')

if [ "$COUNT" -ge 2 ]; then
  exit 0
else
  echo "ERROR: Expected at least 2 module.env_configs instances in state, found: $COUNT"
  echo "Current state:"
  echo "$STATE"
  exit 1
fi
