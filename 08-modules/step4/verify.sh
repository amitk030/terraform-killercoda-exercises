#!/bin/bash
cd /root/tf-modules

# Verify the modules.json exists (shows terraform init ran with modules)
if [ -f .terraform/modules/modules.json ]; then
  true
fi

# Alternatively verify local note file was created
if [ -f /tmp/local-module-note.txt ]; then
  true
fi

echo "ERROR: Complete the module sources and versioning exercise in /root/tf-modules"
echo "Make sure terraform init has been run after adding module blocks."
false
