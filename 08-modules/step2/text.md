# Step 2 — Call the Module and Read Outputs

## Task

Create a root configuration that calls the `file-generator` module multiple times with different arguments.

Create `/root/tf-modules/main.tf`:

```hcl
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

# Call the module for a dev config file
module "dev_config" {
  source = "./modules/file-generator"

  filename = "/tmp/dev-config.txt"
  content  = "Environment: dev\nDebug: true\nLog Level: verbose\n"
  label    = "dev"
}

# Call the same module for a prod config file
module "prod_config" {
  source = "./modules/file-generator"

  filename        = "/tmp/prod-config.txt"
  content         = "Environment: prod\nDebug: false\nLog Level: error\n"
  file_permission = "0600"
  label           = "prod"
}

# Access module outputs in the root module
output "dev_file_path" {
  value = module.dev_config.filepath
}

output "prod_file_path" {
  value = module.prod_config.filepath
}

output "all_labels" {
  value = [module.dev_config.label, module.prod_config.label]
}
```

Initialize (required for new modules) and apply:

```bash
cd /root/tf-modules

# init must be re-run when you add new modules
terraform init
terraform apply -auto-approve

cat /tmp/dev-config.txt
cat /tmp/prod-config.txt
terraform output

# Module resources appear in state with module prefix
terraform state list
```

### Key observation

Notice how `terraform state list` shows:
```
module.dev_config.local_file.generated
module.prod_config.local_file.generated
```

The module name is part of the resource address.

<details><summary>Solution</summary>
<p>

```bash
cat > /root/tf-modules/main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

module "dev_config" {
  source   = "./modules/file-generator"
  filename = "/tmp/dev-config.txt"
  content  = "Environment: dev\nDebug: true\n"
  label    = "dev"
}

module "prod_config" {
  source          = "./modules/file-generator"
  filename        = "/tmp/prod-config.txt"
  content         = "Environment: prod\nDebug: false\n"
  file_permission = "0600"
  label           = "prod"
}

output "dev_file_path"  { value = module.dev_config.filepath }
output "prod_file_path" { value = module.prod_config.filepath }
output "all_labels"     { value = [module.dev_config.label, module.prod_config.label] }
EOF

cd /root/tf-modules
terraform init
terraform apply -auto-approve
terraform state list
terraform output
```

</p>
</details>
