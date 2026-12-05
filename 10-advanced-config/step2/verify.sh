#!/bin/bash
cd /root/tf-advanced

if grep -q "^check " main.tf && grep -q "assert {" main.tf; then
  if terraform state list 2>/dev/null | grep -q "local_file"; then
    true
  else
    echo "ERROR: No local_file resources in state. Run 'terraform apply -auto-approve'"
    false
  fi
else
  echo "ERROR: main.tf must contain check block(s) with assert blocks"
  false
fi
