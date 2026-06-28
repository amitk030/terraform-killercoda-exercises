#!/bin/bash
if [ -f /root/tf-workflow/.terraform.lock.hcl ] && \
   [ -d /root/tf-workflow/.terraform ]; then
  exit 0
else
  echo "ERROR: Run 'terraform init' inside /root/tf-workflow"
  exit 1
fi
