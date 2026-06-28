#!/bin/bash
cd /root/tf-resources 2>/dev/null || { echo "ERROR: /root/tf-resources not found"; exit 1; }

STATE=$(terraform state list 2>/dev/null)

# Expect local_file.config and 3 replicas
if echo "$STATE" | grep -q "local_file.config" && \
   echo "$STATE" | grep -q "local_file.replicas\[0\]"; then
  exit 0
else
  echo "ERROR: Expected local_file.config and local_file.replicas[0] in state"
  echo "Current state: $STATE"
  exit 1
fi
