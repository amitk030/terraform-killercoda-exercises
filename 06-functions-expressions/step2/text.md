# Step 2 — Collection Functions and for Expressions

## Task

Use collection functions and `for` expressions to transform lists and maps dynamically.

### Quick console exploration

```bash
cd /root/tf-functions
terraform console
```

Try these in the console:

```
> length(["a", "b", "c", "b", "a"])
> toset(["a", "b", "c", "b", "a"])
> flatten([["x", "y"], ["z"]])
> merge({"a" = 1}, {"b" = 2}, {"c" = 3})
> keys({"name" = "app", "env" = "prod"})
> values({"name" = "app", "env" = "prod"})
> contains(["dev", "staging", "prod"], "prod")
> [for s in ["dev", "staging", "prod"] : upper(s)]
> {for k, v in {"a" = 1, "b" = 2} : k => v * 10}
> [for s in ["dev", "staging", "prod"] : upper(s) if s != "staging"]
```

Type `exit` when done.

### Use in configuration

Add to `/root/tf-functions/main.tf`:

```hcl
variable "services" {
  type = map(object({
    port    = number
    enabled = bool
  }))
  default = {
    "web"     = { port = 8080, enabled = true }
    "api"     = { port = 9090, enabled = true }
    "metrics" = { port = 9100, enabled = false }
  }
}

locals {
  # Only enabled services
  active_services = { for name, svc in var.services : name => svc if svc.enabled }
  # List of active port numbers
  active_ports = [for name, svc in local.active_services : svc.port]
  # Service summary lines
  service_lines = [for name, svc in var.services : format("%-10s port=%-5d enabled=%s", name, svc.port, svc.enabled)]
}

resource "local_file" "service_registry" {
  filename = "/tmp/service-registry.txt"
  content  = join("\n", local.service_lines)
}

output "active_services" {
  value = keys(local.active_services)
}

output "active_ports" {
  value = local.active_ports
}
```

```bash
cd /root/tf-functions
terraform apply -auto-approve
cat /tmp/service-registry.txt
terraform output active_services
terraform output active_ports
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-functions

cat >> main.tf << 'EOF'

variable "services" {
  type = map(object({ port = number, enabled = bool }))
  default = {
    "web"     = { port = 8080, enabled = true }
    "api"     = { port = 9090, enabled = true }
    "metrics" = { port = 9100, enabled = false }
  }
}

locals {
  active_services = { for name, svc in var.services : name => svc if svc.enabled }
  active_ports    = [for name, svc in local.active_services : svc.port]
  service_lines   = [for name, svc in var.services : "${name}: port=${svc.port} enabled=${svc.enabled}"]
}

resource "local_file" "service_registry" {
  filename = "/tmp/service-registry.txt"
  content  = join("\n", local.service_lines)
}

output "active_services" { value = keys(local.active_services) }
output "active_ports"    { value = local.active_ports }
EOF

terraform apply -auto-approve
cat /tmp/service-registry.txt
terraform output active_services
```

</p>
</details>
