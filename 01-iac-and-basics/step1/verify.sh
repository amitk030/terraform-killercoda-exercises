#!/bin/bash
_check() {
  if [ ! -f /root/tf-basics/main.tf ]; then
    echo "ERROR: /root/tf-basics/main.tf not found"
    return 1
  fi
  if ! grep -q 'resource "local_file"' /root/tf-basics/main.tf || \
     ! grep -q 'hashicorp/local' /root/tf-basics/main.tf; then
    echo "ERROR: main.tf is missing the local_file resource or provider declaration"
    return 1
  fi
}
_check
