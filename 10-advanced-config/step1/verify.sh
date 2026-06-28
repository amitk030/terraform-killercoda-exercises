#!/bin/bash
cd /root/tf-advanced 2>/dev/null || { echo "ERROR: /root/tf-advanced not found"; exit 1; }

if [ ! -f main.tf ]; then
  echo "ERROR: main.tf not found"
  exit 1
fi

if ! grep -q "precondition" main.tf || ! grep -q "postcondition" main.tf; then
  echo "ERROR: main.tf must contain both precondition and postcondition blocks"
  exit 1
fi

if [ -f /tmp/configs/app.conf ]; then
  exit 0
else
  echo "ERROR: /tmp/configs/app.conf not found. Run 'mkdir -p /tmp/configs && terraform apply -auto-approve'"
  exit 1
fi
