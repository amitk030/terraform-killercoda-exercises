# Step 2 — Cross-Resource References and Implicit Dependencies

## Task

Use the output of one resource as the input to another, creating an **implicit dependency**.

Add to `/root/tf-resources/main.tf`:

```hcl
# Generate a unique ID
resource "random_string" "app_id" {
  length  = 8
  special = false
  upper   = false
}

# Use the random string in a file name — this creates an implicit dependency
# Terraform knows it must create random_string.app_id BEFORE local_file.app_manifest
resource "local_file" "app_manifest" {
  filename = "/tmp/app-${random_string.app_id.result}.txt"
  content  = <<-EOT
    Application ID: ${random_string.app_id.result}
    Managed by Terraform
    Created at: ${timestamp()}
  EOT
}

output "app_id" {
  value = random_string.app_id.result
}

output "manifest_path" {
  value = local_file.app_manifest.filename
}
```

Apply and observe the dependency ordering:

```bash
cd /root/tf-resources
terraform apply -auto-approve

# Terraform automatically created random_string first, then the file
APP_ID=$(terraform output -raw app_id)
echo "App ID: $APP_ID"
cat /tmp/app-${APP_ID}.txt

# Visualize the dependency graph
terraform graph
```

### How implicit dependencies work

When you write `random_string.app_id.result`, Terraform:
1. Records that `local_file.app_manifest` depends on `random_string.app_id`
2. Ensures `random_string.app_id` is applied first
3. Passes the actual value of `.result` to `local_file.app_manifest`

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-resources

cat >> main.tf << 'EOF'

resource "random_string" "app_id" {
  length  = 8
  special = false
  upper   = false
}

resource "local_file" "app_manifest" {
  filename = "/tmp/app-${random_string.app_id.result}.txt"
  content  = "Application ID: ${random_string.app_id.result}\n"
}

output "app_id" {
  value = random_string.app_id.result
}
EOF

terraform apply -auto-approve
terraform output app_id
terraform state list
```

</p>
</details>
