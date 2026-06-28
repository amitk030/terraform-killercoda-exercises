# Step 3 — Refactor with the moved Block

## Scenario

You need to rename a resource from `local_file.old_name` to `local_file.new_name`. Using the `moved` block, Terraform can update the state without destroying and recreating the resource.

## Setup

```bash
mkdir -p /root/tf-moved && cd /root/tf-moved

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

resource "local_file" "old_name" {
  filename = "/tmp/moved-example.txt"
  content  = "This resource will be renamed in state."
}
EOF

terraform init
terraform apply -auto-approve
terraform state list
```

## Rename with the moved block

Now rename `local_file.old_name` to `local_file.new_name` **declaratively** — Terraform will:
1. Record the intent in the plan
2. Update state to use the new address
3. NOT destroy or recreate the real file

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

# The moved block tells Terraform how state should be updated
moved {
  from = local_file.old_name
  to   = local_file.new_name
}

# The resource block now uses the new name
resource "local_file" "new_name" {
  filename = "/tmp/moved-example.txt"
  content  = "This resource will be renamed in state."
}
EOF

# Plan shows the move explicitly
terraform plan

# Apply — no destroy/create, just a state rename
terraform apply -auto-approve

terraform state list
# Should show: local_file.new_name (not old_name)

# The file still exists
cat /tmp/moved-example.txt
```

### Difference between `moved {}` and `terraform state mv`

| | `moved {}` block | `terraform state mv` |
|--|--|--|
| Approach | Declarative (in config) | Imperative (CLI) |
| Reviewable in plan | ✅ Yes | ❌ No |
| Tracked in config history | ✅ Yes | ❌ No |
| Works with for_each | ✅ Yes | Tricky |

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-moved && cd /root/tf-moved

# Initial state
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "old_name" {
  filename = "/tmp/moved-example.txt"
  content  = "This resource will be renamed in state."
}
EOF
terraform init && terraform apply -auto-approve

# Rename with moved block
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
moved {
  from = local_file.old_name
  to   = local_file.new_name
}
resource "local_file" "new_name" {
  filename = "/tmp/moved-example.txt"
  content  = "This resource will be renamed in state."
}
EOF

terraform plan
terraform apply -auto-approve
terraform state list
```

</p>
</details>
