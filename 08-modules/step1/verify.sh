#!/bin/bash
MODULE_DIR="/root/tf-modules/modules/file-generator"

for f in variables.tf main.tf outputs.tf; do
  if [ ! -f "$MODULE_DIR/$f" ]; then
    echo "ERROR: $MODULE_DIR/$f not found"
    exit 1
  fi
done

if grep -q "variable" "$MODULE_DIR/variables.tf" && \
   grep -q "local_file" "$MODULE_DIR/main.tf" && \
   grep -q "output" "$MODULE_DIR/outputs.tf"; then
  exit 0
else
  echo "ERROR: Module files are missing required content"
  exit 1
fi
