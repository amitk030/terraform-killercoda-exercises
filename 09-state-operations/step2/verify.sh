#!/bin/bash
cd /root/tf-drift 2>/dev/null || { echo "ERROR: /root/tf-drift not found. Complete the setup steps."; false; }

# Terraform state should have the resource
STATE=$(terraform state list 2>/dev/null)
if ! echo "$STATE" | grep -q "local_file.app_config"; then
  echo "ERROR: local_file.app_config not in state. Run the setup and apply steps first."
  false
fi

# Verify the file exists (whether drift was accepted or reverted)
if [ -f /tmp/drift-config.txt ]; then
  true
else
  echo "ERROR: /tmp/drift-config.txt not found"
  false
fi
