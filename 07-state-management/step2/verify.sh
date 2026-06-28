#!/bin/bash
cd /root/tf-state

# Verify state pull backup was created
if [ -f /tmp/state-backup.json ]; then
  if python3 -c "import json; json.load(open('/tmp/state-backup.json'))" 2>/dev/null; then
    exit 0
  fi
fi

# Alternative: just verify we can list state
STATE=$(terraform state list 2>/dev/null)
if echo "$STATE" | grep -q "local_file"; then
  exit 0
else
  echo "ERROR: Could not list state or no local_file resources found"
  echo "Run: cd /root/tf-state && terraform state list"
  exit 1
fi
