#!/bin/bash
# Check either the legacy import or modern import block approach
for dir in /root/tf-import /root/tf-import-v2; do
  if [ -d "$dir" ]; then
    cd "$dir"
    STATE=$(terraform state list 2>/dev/null)
    if echo "$STATE" | grep -q "local_file\." && [ -f /tmp/pre-existing.txt ]; then
      exit 0
    fi
  fi
done

echo "ERROR: Could not find an imported local_file resource in /root/tf-import or /root/tf-import-v2"
echo "Follow the steps to import /tmp/pre-existing.txt"
exit 1
