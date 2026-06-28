# Step 2 — Complex Types: Lists and Maps

## Task

Use `list(string)` and `map(string)` variables to create multiple files dynamically.

Add to `/root/tf-vars/variables.tf`:

```hcl
variable "environments" {
  type        = list(string)
  description = "List of environment names"
  default     = ["dev", "staging", "prod"]
}

variable "app_settings" {
  type        = map(string)
  description = "Application configuration key-value pairs"
  default = {
    app_name = "myapp"
    version  = "1.0.0"
    region   = "us-east-1"
  }
}
```

Update `/root/tf-vars/main.tf` to add resources using these variables:

```hcl
# Create a file for each environment using for_each
resource "local_file" "env_config" {
  for_each = toset(var.environments)

  filename = "/tmp/config-${each.key}.txt"
  content  = "Environment: ${each.key}\nApp: ${var.app_settings["app_name"]}\nVersion: ${var.app_settings["version"]}\n"
}

# Create a summary file using the map
resource "local_file" "settings_summary" {
  filename = "/tmp/settings.txt"
  content  = join("\n", [for k, v in var.app_settings : "${k} = ${v}"])
}
```

Apply and verify:

```bash
cd /root/tf-vars
terraform apply -auto-approve

terraform state list
cat /tmp/config-dev.txt
cat /tmp/config-prod.txt
cat /tmp/settings.txt
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-vars

cat >> variables.tf << 'EOF'

variable "environments" {
  type    = list(string)
  default = ["dev", "staging", "prod"]
}

variable "app_settings" {
  type = map(string)
  default = {
    app_name = "myapp"
    version  = "1.0.0"
    region   = "us-east-1"
  }
}
EOF

cat >> main.tf << 'EOF'

resource "local_file" "env_config" {
  for_each = toset(var.environments)
  filename = "/tmp/config-${each.key}.txt"
  content  = "Environment: ${each.key}\nApp: ${var.app_settings["app_name"]}\n"
}

resource "local_file" "settings_summary" {
  filename = "/tmp/settings.txt"
  content  = join("\n", [for k, v in var.app_settings : "${k} = ${v}"])
}
EOF

terraform apply -auto-approve
terraform state list
cat /tmp/config-dev.txt
cat /tmp/settings.txt
```

</p>
</details>
