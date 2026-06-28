# Step 3 — Object Types and Variable Validation

## Task

Define a structured `object` variable and add a `validation` block to enforce constraints.

Add to `/root/tf-vars/variables.tf`:

```hcl
variable "app_config" {
  type = object({
    name        = string
    port        = number
    debug_mode  = bool
    tags        = list(string)
  })
  description = "Application configuration object"
  default = {
    name       = "webserver"
    port       = 8080
    debug_mode = false
    tags       = ["web", "backend"]
  }

  validation {
    condition     = var.app_config.port >= 1024 && var.app_config.port <= 65535
    error_message = "Port must be between 1024 and 65535."
  }

  validation {
    condition     = length(var.app_config.name) > 0
    error_message = "App name must not be empty."
  }
}
```

Add to `/root/tf-vars/main.tf`:

```hcl
resource "local_file" "app_info" {
  filename = "/tmp/app-info.txt"
  content  = <<-EOT
    Name:       ${var.app_config.name}
    Port:       ${var.app_config.port}
    Debug Mode: ${var.app_config.debug_mode}
    Tags:       ${join(", ", var.app_config.tags)}
  EOT
}
```

Test the validation by passing an invalid value:

```bash
cd /root/tf-vars

# This should fail validation
terraform plan -var='app_config={"name":"test","port":80,"debug_mode":false,"tags":["x"]}'

# Valid value — should succeed
terraform apply -auto-approve
cat /tmp/app-info.txt
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-vars

cat >> variables.tf << 'EOF'

variable "app_config" {
  type = object({
    name       = string
    port       = number
    debug_mode = bool
    tags       = list(string)
  })
  default = {
    name       = "webserver"
    port       = 8080
    debug_mode = false
    tags       = ["web", "backend"]
  }
  validation {
    condition     = var.app_config.port >= 1024 && var.app_config.port <= 65535
    error_message = "Port must be between 1024 and 65535."
  }
}
EOF

cat >> main.tf << 'EOF'

resource "local_file" "app_info" {
  filename = "/tmp/app-info.txt"
  content  = "Name: ${var.app_config.name}\nPort: ${var.app_config.port}\n"
}
EOF

# Test invalid value
terraform plan -var='app_config={"name":"test","port":80,"debug_mode":false,"tags":["x"]}' 2>&1 | grep -A2 "Error"

# Apply with valid defaults
terraform apply -auto-approve
cat /tmp/app-info.txt
```

</p>
</details>
