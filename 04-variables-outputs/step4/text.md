# Step 4 — Output Values

## Task

Define output values to expose information from your configuration, then use the `terraform output` CLI command to retrieve them.

Create `/root/tf-vars/outputs.tf`:

```hcl
output "env_file_paths" {
  description = "Paths of all created environment config files"
  value       = [for k, v in local_file.env_config : v.filename]
}

output "settings_content" {
  description = "Content of the settings summary file"
  value       = local_file.settings_summary.content
}

output "app_port" {
  description = "Application port from config object"
  value       = var.app_config.port
}

output "app_tags" {
  description = "Tags from config object"
  value       = var.app_config.tags
}
```

Apply and explore outputs:

```bash
cd /root/tf-vars
terraform apply -auto-approve

# Show all outputs
terraform output

# Show a specific output
terraform output app_port

# Get the raw value (no quotes — useful for scripting)
terraform output -raw settings_content

# Get JSON format (for automation/scripting)
terraform output -json

# Use output in a script
PORT=$(terraform output -raw app_port)
echo "App will listen on port: $PORT"
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-vars

cat > outputs.tf << 'EOF'
output "env_file_paths" {
  value = [for k, v in local_file.env_config : v.filename]
}

output "settings_content" {
  value = local_file.settings_summary.content
}

output "app_port" {
  value = var.app_config.port
}

output "app_tags" {
  value = var.app_config.tags
}
EOF

terraform apply -auto-approve
terraform output
terraform output app_port
terraform output -json
PORT=$(terraform output -raw app_port)
echo "Port: $PORT"
```

</p>
</details>
