#!/bin/bash
cd /root/tf-workflow
RESULT=$(terraform validate -json 2>/dev/null)
if echo "$RESULT" | grep -q '"valid": *true'; then
  true
else
  echo "ERROR: Configuration is not valid. Fix any syntax errors in main.tf and run terraform validate."
  false
fi
