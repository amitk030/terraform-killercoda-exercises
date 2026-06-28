#!/bin/bash
if [ -f /root/tf-workflow/tfplan ]; then
  exit 0
else
  echo "ERROR: Saved plan file 'tfplan' not found in /root/tf-workflow."
  echo "Run: cd /root/tf-workflow && terraform plan -out=tfplan"
  exit 1
fi
