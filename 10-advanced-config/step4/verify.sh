#!/bin/bash
# Verify that TF_LOG was used to produce a log file
LOG_FILES=(/tmp/terraform-debug.log /tmp/apply-info.log /tmp/terraform.log)

for f in "${LOG_FILES[@]}"; do
  if [ -f "$f" ] && [ -s "$f" ]; then
    # Verify it looks like a Terraform log (contains "terraform" or "plugin")
    if grep -qi "terraform\|plugin\|provider" "$f" 2>/dev/null; then
      exit 0
    fi
  fi
done

echo "ERROR: No Terraform log file found."
echo "Run: TF_LOG=DEBUG TF_LOG_PATH=/tmp/terraform-debug.log terraform plan"
echo "in /root/tf-advanced to create a log file."
exit 1
