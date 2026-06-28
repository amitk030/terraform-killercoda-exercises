# Step 1 — Configure Provider Version Constraints

## Task

Create a Terraform configuration that uses version constraints to pin the `hashicorp/random` provider.

```bash
mkdir -p /root/tf-providers && cd /root/tf-providers
```

Create `/root/tf-providers/main.tf`:

```hcl
terraform {
  required_version = ">= 1.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

output "random_suffix" {
  value = random_string.suffix.result
}
```

Then initialize:

```bash
terraform init
```

### Understanding the constraint `~> 3.5`

This is a **pessimistic constraint** — it allows `3.5`, `3.6`, `3.7`, ... but **not** `4.0`. It prevents breaking changes from major version upgrades while still receiving bug fixes and minor features.

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-providers && cd /root/tf-providers

cat > main.tf << 'EOF'
terraform {
  required_version = ">= 1.0"

  required_providers {
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

resource "random_string" "suffix" {
  length  = 8
  special = false
  upper   = false
}

output "random_suffix" {
  value = random_string.suffix.result
}
EOF

terraform init
```

</p>
</details>
