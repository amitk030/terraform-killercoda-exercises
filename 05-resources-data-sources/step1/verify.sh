#!/bin/bash
cd /root/tf-resources 2>/dev/null || { echo "ERROR: /root/tf-resources not found"; false; }

STATE=$(terraform state list 2>/dev/null)

# Expect local_file.config and 3 replicas
if echo "$STATE" | grep -q "local_file.config" && \
   echo "$STATE" | grep -q "local_file.replicas\[0\]"; then
  true
else
  echo "ERROR: Expected local_file.config and local_file.replicas[0] in state"
  echo "Current state: $STATE"
  false
fi
