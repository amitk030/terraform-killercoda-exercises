#!/bin/bash
cd /root/tf-modules 2>/dev/null || { echo "ERROR: /root/tf-modules not found"; false; }

STATE=$(terraform state list 2>/dev/null)

if echo "$STATE" | grep -q "module.dev_config" && \
   echo "$STATE" | grep -q "module.prod_config"; then
  true
else
  echo "ERROR: Expected module.dev_config and module.prod_config in state"
  echo "Run: cd /root/tf-modules && terraform init && terraform apply -auto-approve"
  false
fi
