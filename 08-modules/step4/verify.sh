#!/bin/bash
_check() {
  cd /root/tf-modules 2>/dev/null || return 1
  if [ -f .terraform/modules/modules.json ] || [ -f /tmp/local-module-note.txt ]; then
    return 0
  fi
  echo "ERROR: Complete the module sources and versioning exercise in /root/tf-modules"
  echo "Make sure terraform init has been run after adding module blocks."
  return 1
}
_check
