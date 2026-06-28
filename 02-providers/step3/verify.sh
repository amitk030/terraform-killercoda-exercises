#!/bin/bash
cd /root/tf-providers

# Both resources must be in state
STATE=$(terraform state list 2>/dev/null)

if echo "$STATE" | grep -q "random_string.app_id" && \
   echo "$STATE" | grep -q "local_file.app_config"; then
  exit 0
else
  echo "ERROR: Expected both random_string.app_id and local_file.app_config in state."
  echo "Run 'terraform apply -auto-approve' in /root/tf-providers"
  exit 1
fi
