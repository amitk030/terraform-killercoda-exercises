# Step 4 — Remove Resources from State with the removed Block

## Scenario

You want to stop managing a resource with Terraform, but you don't want Terraform to destroy the actual infrastructure. Use the `removed` block (Terraform 1.7+) to declaratively drop the resource from state.

## Setup

```bash
mkdir -p /root/tf-removed && cd /root/tf-removed

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

resource "local_file" "config_a" {
  filename = "/tmp/removed-a.txt"
  content  = "Config A — to be unmanaged"
}

resource "local_file" "config_b" {
  filename = "/tmp/removed-b.txt"
  content  = "Config B — will stay managed"
}
EOF

terraform init
terraform apply -auto-approve
terraform state list
```

## Use the removed block

Stop managing `config_a` without destroying the file:

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

# Remove config_a from state WITHOUT destroying it
removed {
  from = local_file.config_a

  lifecycle {
    destroy = false   # the real file is NOT deleted
  }
}

# config_b remains managed
resource "local_file" "config_b" {
  filename = "/tmp/removed-b.txt"
  content  = "Config B — will stay managed"
}
EOF

# Plan shows the removal
terraform plan

# Apply removes config_a from state
terraform apply -auto-approve

terraform state list
# Should show only: local_file.config_b

# But the actual file still exists!
cat /tmp/removed-a.txt
```

### Difference between `removed {}` and `terraform state rm`

| | `removed {}` block | `terraform state rm` |
|--|--|--|
| Approach | Declarative (in config) | Imperative (CLI) |
| Reviewable in plan | ✅ Yes | ❌ No |
| Can optionally destroy | ✅ (`destroy = true`) | ❌ No |
| Minimum Terraform version | 1.7 | Any |

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-removed && cd /root/tf-removed

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "config_a" {
  filename = "/tmp/removed-a.txt"
  content  = "Config A"
}
resource "local_file" "config_b" {
  filename = "/tmp/removed-b.txt"
  content  = "Config B"
}
EOF
terraform init && terraform apply -auto-approve

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
removed {
  from = local_file.config_a
  lifecycle { destroy = false }
}
resource "local_file" "config_b" {
  filename = "/tmp/removed-b.txt"
  content  = "Config B"
}
EOF

terraform apply -auto-approve
terraform state list
cat /tmp/removed-a.txt   # still exists!
```

</p>
</details>
