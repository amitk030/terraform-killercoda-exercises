#!/bin/bash
cd /root/tf-advanced 2>/dev/null || { echo "ERROR: /root/tf-advanced not found"; false; }

if [ ! -f main.tf ]; then
  echo "ERROR: main.tf not found"
  false
fi

if ! grep -q "precondition" main.tf || ! grep -q "postcondition" main.tf; then
  echo "ERROR: main.tf must contain both precondition and postcondition blocks"
  false
fi

if [ -f /tmp/configs/app.conf ]; then
  true
else
  echo "ERROR: /tmp/configs/app.conf not found. Run 'mkdir -p /tmp/configs && terraform apply -auto-approve'"
  false
fi
