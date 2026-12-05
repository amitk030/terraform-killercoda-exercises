#!/bin/bash
cd /root/tf-removed 2>/dev/null || { echo "ERROR: /root/tf-removed not found"; false; }

STATE=$(terraform state list 2>/dev/null)

# config_a should NOT be in state
if echo "$STATE" | grep -q "local_file.config_a"; then
  echo "ERROR: local_file.config_a is still in state. Apply the removed block."
  false
fi

# config_b should still be in state
if ! echo "$STATE" | grep -q "local_file.config_b"; then
  echo "ERROR: local_file.config_b should still be in state"
  false
fi

# The actual file should still exist (removed from state, not from disk)
if [ ! -f /tmp/removed-a.txt ]; then
  echo "ERROR: /tmp/removed-a.txt was deleted — removed block with destroy=false should NOT delete the file"
  false
fi

true
