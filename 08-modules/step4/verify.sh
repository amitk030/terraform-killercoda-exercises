#!/bin/bash
cd /root/tf-modules

# Verify the modules.json exists (shows terraform init ran with modules)
if [ -f .terraform/modules/modules.json ]; then
  exit 0
fi

# Alternatively verify local note file was created
if [ -f /tmp/local-module-note.txt ]; then
  exit 0
fi

echo "ERROR: Complete the module sources and versioning exercise in /root/tf-modules"
echo "Make sure terraform init has been run after adding module blocks."
exit 1
