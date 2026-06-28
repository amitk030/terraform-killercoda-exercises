#!/bin/bash
cd /root/tf-drift 2>/dev/null || { echo "ERROR: /root/tf-drift not found. Complete the setup steps."; exit 1; }

# Terraform state should have the resource
STATE=$(terraform state list 2>/dev/null)
if ! echo "$STATE" | grep -q "local_file.app_config"; then
  echo "ERROR: local_file.app_config not in state. Run the setup and apply steps first."
  exit 1
fi

# Verify the file exists (whether drift was accepted or reverted)
if [ -f /tmp/drift-config.txt ]; then
  exit 0
else
  echo "ERROR: /tmp/drift-config.txt not found"
  exit 1
fi
