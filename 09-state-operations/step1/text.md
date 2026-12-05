# Step 1 — Import Existing Infrastructure

## Scenario

A `random_string` resource was created outside of Terraform (or its state was lost). You need to bring it back under Terraform management using `terraform import`.

> **Note:** Not all resources support import — it depends on the provider implementation. `hashicorp/random` and most major cloud providers support it. `hashicorp/local` does **not**.

## Task

```bash
mkdir -p /root/tf-import && cd /root/tf-import
```

**Step 1:** Write the configuration and apply it to create the resource:

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

resource "random_string" "app_id" {
  length  = 8
  special = false
  upper   = false
}

output "app_id" {
  value = random_string.app_id.result
}
EOF

terraform init
terraform apply -auto-approve

# Capture the generated value
APP_ID=$(terraform output -raw app_id)
echo "Generated ID: $APP_ID"
```

**Step 2:** Simulate "resource exists but is not in state" by removing it from state:

```bash
terraform state rm random_string.app_id
terraform state list   # empty — Terraform no longer tracks it
```

**Step 3:** Import the existing resource back into state:

```bash
# For random_string, the import ID is the result value itself
terraform import random_string.app_id "$APP_ID"

terraform state list
terraform state show random_string.app_id
```

**Step 4:** Verify no changes are needed:

```bash
terraform plan
# Should show: No changes. Your infrastructure matches the configuration.
```

### Key import facts

- `terraform import <address> <id>` — adds a resource to state without creating it
- The import **ID format** is provider-specific (file path, resource name, UUID, etc.)
- After import, always run `terraform plan` to confirm the config matches reality
- If the config doesn't match the imported attributes, Terraform will show a diff

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-import && cd /root/tf-import

cat > main.tf << 'EOF'
terraform {
  required_providers {
    random = { source = "hashicorp/random", version = "~> 3.5" }
  }
}
resource "random_string" "app_id" {
  length  = 8
  special = false
  upper   = false
}
output "app_id" {
  value = random_string.app_id.result
}
EOF

terraform init
terraform apply -auto-approve

APP_ID=$(terraform output -raw app_id)
echo "Generated ID: $APP_ID"

# Simulate losing state
terraform state rm random_string.app_id

# Import back
terraform import random_string.app_id "$APP_ID"
terraform state list
terraform plan
```

</p>
</details>
