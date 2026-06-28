#!/bin/bash
cd /root/tf-sensitive 2>/dev/null || { echo "ERROR: /root/tf-sensitive not found"; exit 1; }

if [ ! -f main.tf ]; then
  echo "ERROR: main.tf not found"
  exit 1
fi

if ! grep -q "sensitive.*=.*true" main.tf; then
  echo "ERROR: main.tf must contain sensitive = true on at least one variable or output"
  exit 1
fi

if ! grep -q "nonsensitive" main.tf; then
  echo "ERROR: main.tf must use the nonsensitive() function"
  exit 1
fi

if terraform state list 2>/dev/null | grep -q "local_file"; then
  exit 0
else
  echo "ERROR: Run 'terraform apply -auto-approve' in /root/tf-sensitive"
  exit 1
fi
