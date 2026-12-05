# Step 3 — Sensitive Variables and Outputs

## Task

Mark variables and outputs as `sensitive` to prevent secret values from appearing in logs and CLI output.

```bash
mkdir -p /root/tf-sensitive && cd /root/tf-sensitive
```

Create `/root/tf-sensitive/main.tf`:

```hcl
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "db_password" {
  type        = string
  description = "Database password — never logged"
  sensitive   = true
  default     = "SuperSecret123!"
}

variable "db_username" {
  type    = string
  default = "admin"
}

variable "api_key" {
  type      = string
  sensitive = true
  default   = "sk-abc123xyz789"
}

resource "local_file" "db_config" {
  filename = "/tmp/db-config.txt"
  # Writing a sensitive value to a file — Terraform will warn about this
  content  = "username=${var.db_username}\npassword=${var.db_password}\n"
}

# Sensitive output — redacted in CLI output
output "db_password_check" {
  value     = var.db_password
  sensitive = true
}

# Non-sensitive output — visible in CLI
output "db_username" {
  value = var.db_username
}

# Use nonsensitive() to explicitly reveal a value you deem safe to show
output "password_length" {
  value     = length(nonsensitive(var.db_password))
  description = "Length of the password (not the password itself)"
}
```

Apply and observe:

```bash
terraform init
terraform apply -auto-approve
```

Notice: sensitive values are shown as `(sensitive value)` in the plan and output.

```bash
# Redacted in output
terraform output db_password_check
# Shows: (sensitive value)

# Use -raw to reveal (be careful in scripts!)
terraform output -raw db_password_check

# Pass sensitive values via environment variables (safest method)
export TF_VAR_db_password="FromEnvVar!99"
terraform apply -auto-approve
unset TF_VAR_db_password
```

### Important: State file stores sensitive values in plain text

```bash
# WARNING: This shows the actual password in the state file
grep "password" /tmp/db-config.txt
```

Protect your state backend — use encryption and access controls.

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-sensitive && cd /root/tf-sensitive

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "db_password" {
  type      = string
  sensitive = true
  default   = "SuperSecret123!"
}
variable "db_username" {
  type    = string
  default = "admin"
}
variable "api_key" {
  type      = string
  sensitive = true
  default   = "sk-abc123"
}

resource "local_file" "db_config" {
  filename = "/tmp/db-config.txt"
  content  = "username=${var.db_username}\npassword=${var.db_password}\n"
}

output "db_password_check" {
  value     = var.db_password
  sensitive = true
}
output "db_username"     { value = var.db_username }
output "password_length" { value = length(nonsensitive(var.db_password)) }
EOF

terraform init
terraform apply -auto-approve

terraform output db_password_check   # shows (sensitive value)
terraform output db_username         # shows admin
terraform output password_length     # shows 16
```

</p>
</details>
