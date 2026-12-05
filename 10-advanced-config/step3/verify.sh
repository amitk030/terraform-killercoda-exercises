#!/bin/bash
_check() {
  cd /root/tf-sensitive 2>/dev/null || { echo "ERROR: /root/tf-sensitive not found"; return 1; }
  if [ ! -f main.tf ]; then
    echo "ERROR: main.tf not found"
    return 1
  fi
  if ! grep -q "sensitive.*=.*true" main.tf; then
    echo "ERROR: main.tf must contain sensitive = true on at least one variable or output"
    return 1
  fi
  if ! grep -q "nonsensitive" main.tf; then
    echo "ERROR: main.tf must use the nonsensitive() function"
    return 1
  fi
  if ! terraform state list 2>/dev/null | grep -q "local_file"; then
    echo "ERROR: Run 'terraform apply -auto-approve' in /root/tf-sensitive"
    return 1
  fi
}
_check
