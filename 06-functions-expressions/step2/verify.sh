#!/bin/bash
cd /root/tf-functions

if [ -f /tmp/service-registry.txt ] && \
   terraform state list 2>/dev/null | grep -q "local_file.service_registry"; then
  true
else
  echo "ERROR: /tmp/service-registry.txt not found or local_file.service_registry not in state"
  false
fi
