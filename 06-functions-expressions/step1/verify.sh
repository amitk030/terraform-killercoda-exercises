#!/bin/bash
cd /root/tf-functions 2>/dev/null || { echo "ERROR: /root/tf-functions not found"; exit 1; }

if [ ! -f terraform.tfstate ]; then
  echo "ERROR: terraform apply not run yet"
  exit 1
fi

if [ -f /tmp/service-info.txt ] && terraform state list 2>/dev/null | grep -q "local_file"; then
  exit 0
else
  echo "ERROR: /tmp/service-info.txt not found or local_file not in state"
  exit 1
fi
