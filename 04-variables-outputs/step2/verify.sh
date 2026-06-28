#!/bin/bash
cd /root/tf-vars

STATE=$(terraform state list 2>/dev/null)

# Check that for_each resources were created for at least 2 environments
ENV_COUNT=$(echo "$STATE" | grep -c "local_file.env_config")

if [ "$ENV_COUNT" -ge 2 ] && [ -f /tmp/settings.txt ]; then
  exit 0
else
  echo "ERROR: Expected multiple local_file.env_config resources and /tmp/settings.txt"
  echo "Current state:"
  echo "$STATE"
  exit 1
fi
