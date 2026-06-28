# Step 3 — Use Multiple Providers

## Task

Update the configuration to use **two providers** in one Terraform configuration: `hashicorp/local` and `hashicorp/random`. This demonstrates how Terraform manages multi-provider, service-agnostic workflows.

Replace the contents of `/root/tf-providers/main.tf`:

```hcl
terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5"
    }
  }
}

# Provider 1: random — generates a unique identifier
resource "random_string" "app_id" {
  length  = 6
  special = false
  upper   = false
}

# Provider 2: local — creates a file using the random value
resource "local_file" "app_config" {
  filename = "/tmp/app-config.txt"
  content  = "Application ID: ${random_string.app_id.result}\nCreated by Terraform using two providers."
}

output "app_id" {
  value = random_string.app_id.result
}
```

Then run:

```bash
cd /root/tf-providers
terraform init    # downloads the new local provider
terraform apply -auto-approve

# Verify both resources were created
terraform state list
cat /tmp/app-config.txt
```

### Key insight

Each provider manages a completely different API or system. Terraform's provider model means one workflow — the same `init → plan → apply` — works across any combination of infrastructure platforms.

<details><summary>Solution</summary>
<p>

```bash
cat > /root/tf-providers/main.tf << 'EOF'
terraform {
  required_version = ">= 1.0"

  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = ">= 3.5"
    }
  }
}

resource "random_string" "app_id" {
  length  = 6
  special = false
  upper   = false
}

resource "local_file" "app_config" {
  filename = "/tmp/app-config.txt"
  content  = "Application ID: ${random_string.app_id.result}\nCreated by Terraform using two providers."
}

output "app_id" {
  value = random_string.app_id.result
}
EOF

cd /root/tf-providers
terraform init
terraform apply -auto-approve
terraform state list
cat /tmp/app-config.txt
```

</p>
</details>
