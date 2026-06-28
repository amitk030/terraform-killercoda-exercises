# Step 3 — templatefile and Conditional Expressions

## Task

Use `templatefile()` to render a template file, and use conditional expressions with `count`.

### Part A: templatefile()

Create a template file `/root/tf-functions/nginx.conf.tpl`:

```bash
cat > /root/tf-functions/nginx.conf.tpl << 'EOF'
server {
    listen ${port};
    server_name ${server_name};

    %{ for location in locations ~}
    location ${location} {
        proxy_pass http://backend;
    }
    %{ endfor ~}

    access_log ${enable_logging ? "/var/log/nginx/access.log" : "off"};
}
EOF
```

Add to `/root/tf-functions/main.tf`:

```hcl
variable "nginx_config" {
  type = object({
    port           = number
    server_name    = string
    locations      = list(string)
    enable_logging = bool
  })
  default = {
    port           = 80
    server_name    = "example.com"
    locations      = ["/api", "/health", "/metrics"]
    enable_logging = true
  }
}

resource "local_file" "nginx_conf" {
  filename = "/tmp/nginx.conf"
  content  = templatefile("${path.module}/nginx.conf.tpl", var.nginx_config)
}
```

### Part B: Conditional expressions

Add:

```hcl
variable "create_debug_file" {
  type    = bool
  default = true
}

# count = 1 means create the resource; count = 0 means skip it
resource "local_file" "debug_log" {
  count    = var.create_debug_file ? 1 : 0
  filename = "/tmp/debug.log"
  content  = "Debug mode active\n"
}

output "debug_file_created" {
  value = var.create_debug_file ? "yes" : "no"
}
```

Apply:

```bash
cd /root/tf-functions
terraform apply -auto-approve
cat /tmp/nginx.conf

# Apply with debug disabled
terraform apply -auto-approve -var="create_debug_file=false"
terraform state list | grep debug
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-functions

cat > nginx.conf.tpl << 'EOF'
server {
    listen ${port};
    server_name ${server_name};
%{ for location in locations ~}
    location ${location} { proxy_pass http://backend; }
%{ endfor ~}
    access_log ${enable_logging ? "/var/log/nginx/access.log" : "off"};
}
EOF

cat >> main.tf << 'EOF'

variable "nginx_config" {
  type = object({ port=number, server_name=string, locations=list(string), enable_logging=bool })
  default = { port=80, server_name="example.com", locations=["/api","/health"], enable_logging=true }
}

variable "create_debug_file" {
  type    = bool
  default = true
}

resource "local_file" "nginx_conf" {
  filename = "/tmp/nginx.conf"
  content  = templatefile("${path.module}/nginx.conf.tpl", var.nginx_config)
}

resource "local_file" "debug_log" {
  count    = var.create_debug_file ? 1 : 0
  filename = "/tmp/debug.log"
  content  = "Debug mode active\n"
}

output "debug_file_created" {
  value = var.create_debug_file ? "yes" : "no"
}
EOF

terraform apply -auto-approve
cat /tmp/nginx.conf
```

</p>
</details>
