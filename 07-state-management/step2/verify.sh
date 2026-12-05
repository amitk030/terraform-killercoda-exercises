#!/bin/bash
_check() {
  cd /root/tf-state || return 1
  if [ -f /tmp/state-backup.json ] && \
     python3 -c "import json; json.load(open('/tmp/state-backup.json'))" 2>/dev/null; then
    return 0
  fi
  STATE=$(terraform state list 2>/dev/null)
  if ! echo "$STATE" | grep -q "local_file"; then
    echo "ERROR: Could not list state or no local_file resources found"
    echo "Run: cd /root/tf-state && terraform state list"
    return 1
  fi
}
_check
