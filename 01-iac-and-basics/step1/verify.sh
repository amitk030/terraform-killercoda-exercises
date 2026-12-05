#!/bin/bash
# Verify main.tf exists with required content
if [ ! -f /root/tf-basics/main.tf ]; then
  echo "ERROR: /root/tf-basics/main.tf not found"
  false
fi

if grep -q 'resource "local_file"' /root/tf-basics/main.tf && \
   grep -q 'hashicorp/local' /root/tf-basics/main.tf; then
  true
else
  echo "ERROR: main.tf is missing the local_file resource or provider declaration"
  false
fi
