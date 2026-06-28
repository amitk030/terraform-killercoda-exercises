#!/bin/bash
# Plan doesn't change state, so we just verify terraform is initialized
# and the config is valid (plan would fail if config is broken)
cd /root/tf-basics
terraform validate -json 2>/dev/null | grep -q '"valid":true'
if [ $? -eq 0 ]; then
  exit 0
else
  echo "ERROR: Terraform configuration is not valid. Check main.tf and run terraform init."
  exit 1
fi
