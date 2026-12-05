#!/bin/bash
_check() {
  cd /root/tf-advanced 2>/dev/null || { echo "ERROR: /root/tf-advanced not found"; return 1; }
  if [ ! -f main.tf ]; then
    echo "ERROR: main.tf not found"
    return 1
  fi
  if ! grep -q "precondition" main.tf || ! grep -q "postcondition" main.tf; then
    echo "ERROR: main.tf must contain both precondition and postcondition blocks"
    return 1
  fi
  if [ ! -f /tmp/configs/app.conf ]; then
    echo "ERROR: /tmp/configs/app.conf not found. Run 'mkdir -p /tmp/configs && terraform apply -auto-approve'"
    return 1
  fi
}
_check
