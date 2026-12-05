# Step 1 — Preconditions and Postconditions

## Task

Add `precondition` and `postcondition` blocks to validate resource inputs and outputs.

```bash
mkdir -p /root/tf-advanced && cd /root/tf-advanced
```

Create `/root/tf-advanced/main.tf`:

```hcl
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "config_dir" {
  type        = string
  description = "Directory where config files will be stored"
  default     = "/tmp/configs"
}

variable "max_file_size" {
  type        = number
  description = "Maximum content size in bytes (for demonstration)"
  default     = 500
}

resource "local_file" "app_config" {
  filename = "${var.config_dir}/app.conf"
  content  = <<-EOT
    [application]
    name = myapp
    version = 1.0
    log_level = info
  EOT

  lifecycle {
    precondition {
      condition     = var.max_file_size >= 100
      error_message = "max_file_size must be at least 100 bytes to fit the config."
    }

    postcondition {
      condition     = length(self.content) > 0
      error_message = "Config file content must not be empty after creation."
    }
  }
}

output "config_path" {
  value = local_file.app_config.filename
}
```

Apply and test:

```bash
mkdir -p /tmp/configs
terraform init
terraform apply -auto-approve

# Test the precondition: set max_file_size too small
terraform plan -var="max_file_size=50"
# Should show: Error: Resource precondition failed
```

### How conditions work

- **`precondition`**: evaluated BEFORE the resource action (create/update/destroy)
  - `self` refers to the planned new state of the resource
  - Can reference other resources and variables
- **`postcondition`**: evaluated AFTER the resource action completes
  - `self` refers to the actual created resource attributes
  - Use `self.attribute` checks (e.g. `length(self.content) > 0`) — avoid `fileexists()` here because Terraform evaluates it during the plan phase before the file is written

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-advanced && cd /root/tf-advanced

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
variable "config_dir" {
  type    = string
  default = "/tmp/configs"
}
variable "max_file_size" {
  type    = number
  default = 500
}

resource "local_file" "app_config" {
  filename = "${var.config_dir}/app.conf"
  content  = "[application]\nname = myapp\n"
  lifecycle {
    precondition {
      condition     = var.max_file_size >= 100
      error_message = "max_file_size must be at least 100 bytes."
    }
    postcondition {
      condition     = length(self.content) > 0
      error_message = "Config file content must not be empty after creation."
    }
  }
}

output "config_path" { value = local_file.app_config.filename }
EOF

mkdir -p /tmp/configs
terraform init
terraform apply -auto-approve
terraform plan -var="max_file_size=50" 2>&1 | grep -A 3 "Error\|precondition"
```

</p>
</details>
