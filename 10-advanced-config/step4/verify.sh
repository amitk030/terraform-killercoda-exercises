#!/bin/bash
_check() {
  for f in /tmp/terraform-debug.log /tmp/apply-info.log /tmp/terraform.log; do
    if [ -f "$f" ] && [ -s "$f" ]; then
      if grep -qi "terraform\|plugin\|provider" "$f" 2>/dev/null; then
        return 0
      fi
    fi
  done
  echo "ERROR: No Terraform log file found."
  echo "Run: TF_LOG=DEBUG TF_LOG_PATH=/tmp/terraform-debug.log terraform plan"
  echo "in /root/tf-advanced to create a log file."
  return 1
}
_check
