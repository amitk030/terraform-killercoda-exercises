#!/bin/bash
_check() {
  if [ ! -f /tmp/hello.txt ]; then
    echo "ERROR: /tmp/hello.txt was not created. Run 'terraform apply -auto-approve' in /root/tf-basics"
    return 1
  fi
  if [ ! -f /root/tf-basics/terraform.tfstate ]; then
    echo "ERROR: terraform.tfstate not found. Run 'terraform apply -auto-approve' in /root/tf-basics"
    return 1
  fi
  if ! grep -q "local_file" /root/tf-basics/terraform.tfstate; then
    echo "ERROR: State file does not contain the local_file resource"
    return 1
  fi
}
_check
