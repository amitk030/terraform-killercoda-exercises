# Step 3 — Use for_each with Modules

## Task

Use `for_each` to call a module multiple times dynamically from a single block.

Update `/root/tf-modules/main.tf` — replace the two separate module calls with a single `for_each` call:

```hcl
variable "environments" {
  type = map(object({
    debug_mode  = bool
    log_level   = string
    permission  = string
  }))
  default = {
    dev = {
      debug_mode = true
      log_level  = "verbose"
      permission = "0644"
    }
    staging = {
      debug_mode = true
      log_level  = "info"
      permission = "0644"
    }
    prod = {
      debug_mode = false
      log_level  = "error"
      permission = "0600"
    }
  }
}

module "env_configs" {
  source   = "./modules/file-generator"
  for_each = var.environments

  filename        = "/tmp/${each.key}-config.txt"
  content         = "Env: ${each.key}\nDebug: ${each.value.debug_mode}\nLog Level: ${each.value.log_level}\n"
  file_permission = each.value.permission
  label           = each.key
}

output "all_config_paths" {
  value = { for k, v in module.env_configs : k => v.filepath }
}
```

Apply and verify:

```bash
cd /root/tf-modules

# Keep the old outputs.tf but overwrite main.tf with the for_each version
# (Remove the old module blocks and outputs first)
terraform init
terraform apply -auto-approve

# All three environment configs
terraform state list | grep module.env_configs
cat /tmp/dev-config.txt
cat /tmp/prod-config.txt
terraform output all_config_paths
```

### Module state addresses with for_each

```
module.env_configs["dev"].local_file.generated
module.env_configs["staging"].local_file.generated
module.env_configs["prod"].local_file.generated
```

<details><summary>Solution</summary>
<p>

```bash
cat > /root/tf-modules/main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "environments" {
  type = map(object({ debug_mode = bool, log_level = string, permission = string }))
  default = {
    dev     = { debug_mode = true,  log_level = "verbose", permission = "0644" }
    staging = { debug_mode = true,  log_level = "info",    permission = "0644" }
    prod    = { debug_mode = false, log_level = "error",   permission = "0600" }
  }
}

module "env_configs" {
  source   = "./modules/file-generator"
  for_each = var.environments

  filename        = "/tmp/${each.key}-config.txt"
  content         = "Env: ${each.key}\nDebug: ${each.value.debug_mode}\n"
  file_permission = each.value.permission
  label           = each.key
}

output "all_config_paths" {
  value = { for k, v in module.env_configs : k => v.filepath }
}
EOF

cd /root/tf-modules
terraform init
terraform apply -auto-approve
terraform state list | grep module.env_configs
terraform output all_config_paths
```

</p>
</details>
