#!/bin/bash
cd /root/tf-resources

STATE=$(terraform state list 2>/dev/null)
if echo "$STATE" | grep -q "random_string.app_id" && \
   echo "$STATE" | grep -q "local_file.app_manifest"; then
  true
else
  echo "ERROR: Expected random_string.app_id and local_file.app_manifest in state"
  echo "Current state: $STATE"
  false
fi
