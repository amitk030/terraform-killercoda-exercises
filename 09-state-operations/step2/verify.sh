#!/bin/bash
_check() {
  cd /root/tf-drift 2>/dev/null || { echo "ERROR: /root/tf-drift not found. Complete the setup steps."; return 1; }
  STATE=$(terraform state list 2>/dev/null)
  if ! echo "$STATE" | grep -q "local_file.app_config"; then
    echo "ERROR: local_file.app_config not in state. Run the setup and apply steps first."
    return 1
  fi
  if [ ! -f /tmp/drift-config.txt ]; then
    echo "ERROR: /tmp/drift-config.txt not found"
    return 1
  fi
}
_check
