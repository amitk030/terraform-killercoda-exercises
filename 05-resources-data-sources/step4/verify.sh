#!/bin/bash
cd /root/tf-resources

STATE=$(terraform state list 2>/dev/null)

if echo "$STATE" | grep -q "^data\.local_file\." && \
   [ -f /tmp/config-backup.txt ]; then
  exit 0
else
  echo "ERROR: Expected data.local_file.* in state and /tmp/config-backup.txt to exist"
  echo "Current state:"
  echo "$STATE"
  exit 1
fi
