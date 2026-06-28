#!/bin/bash
# Verify the file was created and state file exists
if [ ! -f /tmp/hello.txt ]; then
  echo "ERROR: /tmp/hello.txt was not created. Run 'terraform apply -auto-approve' in /root/tf-basics"
  exit 1
fi

if [ ! -f /root/tf-basics/terraform.tfstate ]; then
  echo "ERROR: terraform.tfstate not found. Run 'terraform apply -auto-approve' in /root/tf-basics"
  exit 1
fi

# Verify state file contains the resource
if grep -q "local_file" /root/tf-basics/terraform.tfstate; then
  exit 0
else
  echo "ERROR: State file does not contain the local_file resource"
  exit 1
fi
