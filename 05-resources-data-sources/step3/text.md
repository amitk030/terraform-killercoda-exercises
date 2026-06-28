# Step 3 — Explicit Dependencies with depends_on

## Task

Use `depends_on` to create an explicit dependency when the dependency cannot be expressed through attribute references.

Add to `/root/tf-resources/main.tf`:

```hcl
# This resource creates a directory structure (simulated with a local file)
resource "local_file" "init_script" {
  filename = "/tmp/setup/init.sh"
  content  = "#!/bin/bash\necho 'Setup complete'\n"
}

# This resource has no attribute reference to init_script,
# but it MUST be applied after init_script exists.
# We express this with depends_on.
resource "local_file" "app_script" {
  filename = "/tmp/setup/app.sh"
  content  = "#!/bin/bash\nsource /tmp/setup/init.sh\necho 'App started'\n"

  depends_on = [local_file.init_script]
}

# Another resource that depends on BOTH scripts being ready
resource "local_file" "deployment_log" {
  filename = "/tmp/setup/deploy.log"
  content  = "Deployment complete. Init and app scripts ready.\n"

  depends_on = [
    local_file.init_script,
    local_file.app_script,
  ]
}
```

Apply and verify the ordering:

```bash
cd /root/tf-resources
terraform apply -auto-approve

ls /tmp/setup/
cat /tmp/setup/app.sh
terraform state list | grep "setup\|script\|log"
```

### When to use `depends_on`

Use it when:
- A resource produces a side effect (writes to disk, runs a command) that another resource relies on
- The dependency is NOT expressed through an attribute reference
- You use `null_resource` to run provisioners that other resources depend on

Overusing `depends_on` slows down Terraform by preventing parallelism — prefer attribute references when possible.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-resources

cat >> main.tf << 'EOF'

resource "local_file" "init_script" {
  filename = "/tmp/setup/init.sh"
  content  = "#!/bin/bash\necho 'Setup complete'\n"
}

resource "local_file" "app_script" {
  filename   = "/tmp/setup/app.sh"
  content    = "#!/bin/bash\nsource /tmp/setup/init.sh\n"
  depends_on = [local_file.init_script]
}

resource "local_file" "deployment_log" {
  filename   = "/tmp/setup/deploy.log"
  content    = "Deployment complete.\n"
  depends_on = [local_file.init_script, local_file.app_script]
}
EOF

terraform apply -auto-approve
ls /tmp/setup/
```

</p>
</details>
