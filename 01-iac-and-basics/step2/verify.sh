#!/bin/bash
# Verify terraform init was run — lock file and .terraform dir must exist
if [ -f /root/tf-basics/.terraform.lock.hcl ] && \
   [ -d /root/tf-basics/.terraform ]; then
  exit 0
else
  echo "ERROR: Run 'terraform init' inside /root/tf-basics first"
  exit 1
fi
