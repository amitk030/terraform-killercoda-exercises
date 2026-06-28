#!/bin/bash
cd /root/tf-functions

if [ ! -f /tmp/nginx.conf ]; then
  echo "ERROR: /tmp/nginx.conf not found"
  exit 1
fi

if ! grep -q "listen" /tmp/nginx.conf; then
  echo "ERROR: nginx.conf doesn't look like a valid rendered template"
  exit 1
fi

if grep -q "templatefile" main.tf; then
  exit 0
else
  echo "ERROR: templatefile() not used in main.tf"
  exit 1
fi
