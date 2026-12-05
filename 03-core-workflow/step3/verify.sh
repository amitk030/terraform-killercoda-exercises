#!/bin/bash
if [ -f /root/tf-workflow/tfplan ]; then
  true
else
  echo "ERROR: Saved plan file 'tfplan' not found in /root/tf-workflow."
  echo "Run: cd /root/tf-workflow && terraform plan -out=tfplan"
  false
fi
