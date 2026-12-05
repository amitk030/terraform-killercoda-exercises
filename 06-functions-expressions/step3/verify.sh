#!/bin/bash
cd /root/tf-functions

if [ ! -f /tmp/nginx.conf ]; then
  echo "ERROR: /tmp/nginx.conf not found"
  false
fi

if ! grep -q "listen" /tmp/nginx.conf; then
  echo "ERROR: nginx.conf doesn't look like a valid rendered template"
  false
fi

if grep -q "templatefile" main.tf; then
  true
else
  echo "ERROR: templatefile() not used in main.tf"
  false
fi
