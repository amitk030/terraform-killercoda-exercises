#!/bin/bash
if [ ! -f /root/tf-state-backend/custom.tfstate ] || ! grep -q "local_file" /root/tf-state-backend/custom.tfstate; then
  echo "ERROR: /root/tf-state-backend/custom.tfstate not found or does not contain local_file resource"
  echo "Run the steps in /root/tf-state-backend to configure and apply an explicit local backend"
  false
fi
