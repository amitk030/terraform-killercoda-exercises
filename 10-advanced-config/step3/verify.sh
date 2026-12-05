#!/bin/bash
cd /root/tf-sensitive 2>/dev/null || { echo "ERROR: /root/tf-sensitive not found"; false; }

if [ ! -f main.tf ]; then
  echo "ERROR: main.tf not found"
  false
fi

if ! grep -q "sensitive.*=.*true" main.tf; then
  echo "ERROR: main.tf must contain sensitive = true on at least one variable or output"
  false
fi

if ! grep -q "nonsensitive" main.tf; then
  echo "ERROR: main.tf must use the nonsensitive() function"
  false
fi

if terraform state list 2>/dev/null | grep -q "local_file"; then
  true
else
  echo "ERROR: Run 'terraform apply -auto-approve' in /root/tf-sensitive"
  false
fi
