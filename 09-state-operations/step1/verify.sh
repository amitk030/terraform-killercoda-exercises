#!/bin/bash
_check() {
  for dir in /root/tf-import /root/tf-import-v2; do
    if [ -d "$dir" ]; then
      cd "$dir"
      STATE=$(terraform state list 2>/dev/null)
      if echo "$STATE" | grep -q "random_string\.\|local_file\."; then
        return 0
      fi
    fi
  done
  echo "ERROR: No imported resource found in /root/tf-import or /root/tf-import-v2"
  echo "Follow the steps to import the random_string resource"
  return 1
}
_check
