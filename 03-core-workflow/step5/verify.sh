#!/bin/bash
cd /root/tf-workflow

# After destroy, state should show no resources
STATE=$(terraform state list 2>/dev/null)
if [ -z "$STATE" ]; then
  exit 0
else
  echo "ERROR: Resources still in state after destroy: $STATE"
  echo "Run: cd /root/tf-workflow && terraform destroy -auto-approve"
  exit 1
fi
