#!/bin/bash
cd /root/tf-resources

if [ -f /tmp/setup/init.sh ] && \
   [ -f /tmp/setup/app.sh ] && \
   [ -f /tmp/setup/deploy.log ]; then
  # Also check depends_on is in the config
  if grep -q "depends_on" main.tf; then
    exit 0
  else
    echo "ERROR: depends_on not found in main.tf"
    exit 1
  fi
else
  echo "ERROR: Expected files /tmp/setup/init.sh, app.sh, deploy.log not found"
  echo "Run: cd /root/tf-resources && terraform apply -auto-approve"
  exit 1
fi
