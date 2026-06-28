# Step 1 — Primitive Variable Types

## Task

Create a configuration that uses `string`, `number`, and `bool` variables, and practice multiple ways to supply their values.

```bash
mkdir -p /root/tf-vars && cd /root/tf-vars
```

Create `/root/tf-vars/variables.tf`:

```hcl
variable "filename" {
  type        = string
  description = "Path where the file will be created"
  default     = "/tmp/tf-output.txt"
}

variable "line_count" {
  type        = number
  description = "Number of lines to write"
  default     = 3
}

variable "include_timestamp" {
  type        = bool
  description = "Whether to include a timestamp in the file"
  default     = true
}
```

Create `/root/tf-vars/main.tf`:

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "output" {
  filename = var.filename
  content  = "Lines requested: ${var.line_count}\nTimestamp included: ${var.include_timestamp}\n"
}
```

Initialize and apply with different variable sources:

```bash
terraform init

# 1. Use defaults
terraform apply -auto-approve

# 2. Override with -var flag (highest precedence)
terraform apply -auto-approve -var="filename=/tmp/custom.txt" -var="line_count=10"

# 3. Use a .tfvars file
cat > terraform.tfvars << 'EOF'
filename          = "/tmp/from-tfvars.txt"
line_count        = 5
include_timestamp = false
EOF

terraform apply -auto-approve
cat /tmp/from-tfvars.txt

# 4. Use environment variable
TF_VAR_line_count=99 terraform apply -auto-approve
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-vars && cd /root/tf-vars

cat > variables.tf << 'EOF'
variable "filename" {
  type    = string
  default = "/tmp/tf-output.txt"
}
variable "line_count" {
  type    = number
  default = 3
}
variable "include_timestamp" {
  type    = bool
  default = true
}
EOF

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "output" {
  filename = var.filename
  content  = "Lines: ${var.line_count}\nTimestamp: ${var.include_timestamp}\n"
}
EOF

terraform init
terraform apply -auto-approve

cat > terraform.tfvars << 'EOF'
filename          = "/tmp/from-tfvars.txt"
line_count        = 5
include_timestamp = false
EOF

terraform apply -auto-approve
cat /tmp/from-tfvars.txt
```

</p>
</details>
