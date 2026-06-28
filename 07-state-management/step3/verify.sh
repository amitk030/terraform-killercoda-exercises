#!/bin/bash
cd /root/tf-state

STATE=$(terraform state list 2>/dev/null)

# gamma should be removed from state
if echo "$STATE" | grep -q "local_file.gamma"; then
  echo "ERROR: local_file.gamma is still in state. Run 'terraform state rm local_file.gamma'"
  exit 1
fi

# The actual file should still exist
if [ ! -f /tmp/state-gamma.txt ]; then
  echo "ERROR: /tmp/state-gamma.txt was deleted — state rm should NOT delete real resources"
  exit 1
fi

exit 0
