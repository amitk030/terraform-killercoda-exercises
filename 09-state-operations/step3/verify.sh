#!/bin/bash
cd /root/tf-moved 2>/dev/null || { echo "ERROR: /root/tf-moved not found"; exit 1; }

STATE=$(terraform state list 2>/dev/null)

# old_name should be gone; new_name should exist
if echo "$STATE" | grep -q "local_file.old_name"; then
  echo "ERROR: local_file.old_name still in state. Apply the moved block."
  exit 1
fi

if echo "$STATE" | grep -q "local_file.new_name"; then
  if [ -f /tmp/moved-example.txt ]; then
    exit 0
  else
    echo "ERROR: /tmp/moved-example.txt was deleted during the rename — moved block should not destroy resources"
    exit 1
  fi
fi

echo "ERROR: local_file.new_name not found in state"
echo "Current state: $STATE"
exit 1
