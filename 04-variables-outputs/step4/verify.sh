#!/bin/bash
cd /root/tf-vars

if [ ! -f outputs.tf ]; then
  echo "ERROR: outputs.tf not found in /root/tf-vars"
  exit 1
fi

OUTPUTS=$(terraform output -json 2>/dev/null)
if echo "$OUTPUTS" | python3 -c "import sys,json; d=json.load(sys.stdin); exit(0 if len(d) >= 2 else 1)" 2>/dev/null; then
  exit 0
else
  echo "ERROR: Expected at least 2 output values. Run 'terraform apply -auto-approve' and ensure outputs.tf defines outputs."
  exit 1
fi
