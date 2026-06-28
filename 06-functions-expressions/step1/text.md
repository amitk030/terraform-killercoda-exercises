# Step 1 — String Functions

## Task

Use Terraform's string functions to dynamically generate file content. Start with interactive exploration in `terraform console`, then use functions in configuration.

```bash
mkdir -p /root/tf-functions && cd /root/tf-functions
```

### Part A: Explore in terraform console

Initialize first:

```bash
cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
EOF
terraform init
```

Then open the interactive console:

```bash
terraform console
```

Try these string functions (type each and press Enter):

```
> upper("hello terraform")
> lower("HELLO WORLD")
> format("App: %-15s | Env: %s", "webserver", "production")
> replace("hello world", "world", "terraform")
> join(", ", ["alpha", "beta", "gamma"])
> split("-", "dev-us-east-1-web")
> trimspace("  padded string  ")
> substr("terraform", 0, 5)
> length("terraform")
```

Type `exit` to leave the console.

### Part B: Use string functions in configuration

Create `/root/tf-functions/main.tf`:

```hcl
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "service_name" {
  default = "  My Web Service  "
}

variable "env" {
  default = "PRODUCTION"
}

locals {
  clean_name = lower(trimspace(var.service_name))
  clean_env  = lower(var.env)
  tag_string = join("-", [replace(local.clean_name, " ", "-"), local.clean_env])
}

resource "local_file" "service_info" {
  filename = "/tmp/service-info.txt"
  content  = <<-EOT
    Service:  ${local.clean_name}
    Env:      ${local.clean_env}
    Tag:      ${local.tag_string}
    Greeting: ${format("Hello from %s!", upper(local.clean_name))}
  EOT
}

output "service_tag" {
  value = local.tag_string
}
```

```bash
terraform apply -auto-approve
cat /tmp/service-info.txt
terraform output service_tag
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-functions && cd /root/tf-functions

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

variable "service_name" { default = "  My Web Service  " }
variable "env"          { default = "PRODUCTION" }

locals {
  clean_name = lower(trimspace(var.service_name))
  clean_env  = lower(var.env)
  tag_string = join("-", [replace(local.clean_name, " ", "-"), local.clean_env])
}

resource "local_file" "service_info" {
  filename = "/tmp/service-info.txt"
  content  = "Tag: ${local.tag_string}\nGreeting: ${format("Hello from %s!", upper(local.clean_name))}\n"
}

output "service_tag" {
  value = local.tag_string
}
EOF

terraform init
terraform apply -auto-approve
cat /tmp/service-info.txt
```

</p>
</details>
