#!/bin/bash
cd /root/tf-vars

if grep -q "object(" variables.tf && grep -q "validation" variables.tf; then
  if [ -f /tmp/app-info.txt ]; then
    true
  else
    echo "ERROR: /tmp/app-info.txt not found. Run 'terraform apply -auto-approve'"
    false
  fi
else
  echo "ERROR: variables.tf must contain an object type variable with a validation block"
  false
fi
