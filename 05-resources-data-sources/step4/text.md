# Step 4 — Data Source Blocks

## Task

Use a `data` block to read an existing file without managing it with Terraform.

First, create a file outside of Terraform (simulating pre-existing infrastructure):

```bash
cat > /tmp/existing-config.json << 'EOF'
{
  "environment": "production",
  "max_connections": 100,
  "debug": false
}
EOF
```

Now add a data source to `/root/tf-resources/main.tf` to read it:

```hcl
# Data source — reads existing file, does NOT create it
data "local_file" "existing_config" {
  filename = "/tmp/existing-config.json"
}

# Use the data source content in a new managed resource
resource "local_file" "config_backup" {
  filename = "/tmp/config-backup.txt"
  content  = <<-EOT
    Backup created by Terraform
    ---
    Original config content:
    ${data.local_file.existing_config.content}
  EOT
}

output "existing_config_content" {
  value = data.local_file.existing_config.content
}
```

Apply and explore:

```bash
cd /root/tf-resources
terraform apply -auto-approve

# The data source content is available as an output
terraform output existing_config_content

# The backup file was created using the data source content
cat /tmp/config-backup.txt

# Data sources appear in state with the "data." prefix
terraform state list | grep "^data\."
```

### Key differences: resource vs data

| | `resource` | `data` |
|--|---|---|
| Creates infrastructure | ✅ Yes | ❌ No |
| State address | `local_file.name` | `data.local_file.name` |
| Plan symbol | `+` / `~` / `-` | `<=` (read) |

<details><summary>Solution</summary>
<p>

```bash
cat > /tmp/existing-config.json << 'EOF'
{"environment":"production","max_connections":100}
EOF

cat >> /root/tf-resources/main.tf << 'EOF'

data "local_file" "existing_config" {
  filename = "/tmp/existing-config.json"
}

resource "local_file" "config_backup" {
  filename = "/tmp/config-backup.txt"
  content  = "Backup:\n${data.local_file.existing_config.content}\n"
}

output "existing_config_content" {
  value = data.local_file.existing_config.content
}
EOF

cd /root/tf-resources
terraform apply -auto-approve
terraform output existing_config_content
terraform state list | grep "^data\."
```

</p>
</details>
