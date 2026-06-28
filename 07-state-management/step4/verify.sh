#!/bin/bash
# Verify explicit local backend was configured and applied
if [ -f /root/tf-state-backend/custom.tfstate ]; then
  if grep -q "local_file" /root/tf-state-backend/custom.tfstate; then
    exit 0
  fi
fi

echo "ERROR: /root/tf-state-backend/custom.tfstate not found or does not contain local_file resource"
echo "Run the steps in /root/tf-state-backend to configure and apply an explicit local backend"
exit 1
