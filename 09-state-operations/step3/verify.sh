#!/bin/bash
_check() {
  cd /root/tf-moved 2>/dev/null || { echo "ERROR: /root/tf-moved not found"; return 1; }
  STATE=$(terraform state list 2>/dev/null)
  if echo "$STATE" | grep -q "local_file.old_name"; then
    echo "ERROR: local_file.old_name still in state. Apply the moved block."
    return 1
  fi
  if ! echo "$STATE" | grep -q "local_file.new_name"; then
    echo "ERROR: local_file.new_name not found in state"
    echo "Current state: $STATE"
    return 1
  fi
  if [ ! -f /tmp/moved-example.txt ]; then
    echo "ERROR: /tmp/moved-example.txt was deleted — moved block should not destroy resources"
    return 1
  fi
}
_check
