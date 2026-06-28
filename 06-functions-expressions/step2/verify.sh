#!/bin/bash
cd /root/tf-functions

if [ -f /tmp/service-registry.txt ] && \
   terraform state list 2>/dev/null | grep -q "local_file.service_registry"; then
  exit 0
else
  echo "ERROR: /tmp/service-registry.txt not found or local_file.service_registry not in state"
  exit 1
fi
