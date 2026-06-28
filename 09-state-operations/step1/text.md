# Step 1 — Import Existing Infrastructure

## Scenario

A file `/tmp/pre-existing.txt` was created manually — outside of Terraform. You need to bring it under Terraform management without recreating it.

```bash
# Verify the file exists (created in background)
cat /tmp/pre-existing.txt
```

## Task: Import using the legacy command

```bash
mkdir -p /root/tf-import && cd /root/tf-import
```

**Step 1:** Write the Terraform configuration to describe the existing resource:

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

resource "local_file" "pre_existing" {
  filename = "/tmp/pre-existing.txt"
  content  = "This file was created manually, not by Terraform."
}
EOF

terraform init
```

**Step 2:** Import the existing file into state:

```bash
# Format: terraform import <resource_address> <resource_id>
# For local_file, the resource ID is the filename
terraform import local_file.pre_existing /tmp/pre-existing.txt

# Verify it's now in state
terraform state list
terraform state show local_file.pre_existing
```

**Step 3:** Plan to verify Terraform sees no changes needed:

```bash
terraform plan
# Should show: "No changes. Your infrastructure matches the configuration."
```

## Task: Modern import block (Terraform 1.5+)

```bash
mkdir -p /root/tf-import-v2 && cd /root/tf-import-v2

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

import {
  to = local_file.imported
  id = "/tmp/pre-existing.txt"
}

resource "local_file" "imported" {
  filename = "/tmp/pre-existing.txt"
  content  = "This file was created manually, not by Terraform."
}
EOF

terraform init
terraform plan   # shows the import action
terraform apply -auto-approve
terraform state list
```

<details><summary>Solution</summary>
<p>

```bash
# Method 1: Legacy import
mkdir -p /root/tf-import && cd /root/tf-import

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "pre_existing" {
  filename = "/tmp/pre-existing.txt"
  content  = "This file was created manually, not by Terraform."
}
EOF

terraform init
terraform import local_file.pre_existing /tmp/pre-existing.txt
terraform state list
terraform plan
```

</p>
</details>
