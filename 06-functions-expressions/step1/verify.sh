#!/bin/bash
cd /root/tf-functions 2>/dev/null || { echo "ERROR: /root/tf-functions not found"; false; }

if [ ! -f terraform.tfstate ]; then
  echo "ERROR: terraform apply not run yet"
  false
fi

if [ -f /tmp/service-info.txt ] && terraform state list 2>/dev/null | grep -q "local_file"; then
  true
else
  echo "ERROR: /tmp/service-info.txt not found or local_file not in state"
  false
fi
