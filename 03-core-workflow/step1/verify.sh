#!/bin/bash
if [ -f /root/tf-workflow/.terraform.lock.hcl ] && \
   [ -d /root/tf-workflow/.terraform ]; then
  true
else
  echo "ERROR: Run 'terraform init' inside /root/tf-workflow"
  false
fi
