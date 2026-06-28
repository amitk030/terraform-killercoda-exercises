# Step 2 — Detect and Remediate Resource Drift

## Scenario

Terraform manages a file. Someone modifies the file outside of Terraform — this is **drift**. You will detect it and choose how to handle it.

## Setup

```bash
mkdir -p /root/tf-drift && cd /root/tf-drift

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

resource "local_file" "app_config" {
  filename = "/tmp/drift-config.txt"
  content  = "version=1.0\nmode=production\nmax_connections=100\n"
}

output "config_path" {
  value = local_file.app_config.filename
}
EOF

terraform init
terraform apply -auto-approve
cat /tmp/drift-config.txt
```

## Introduce drift

Simulate someone manually editing the file:

```bash
# Manually modify the file (outside Terraform)
echo "version=2.0
mode=debug
max_connections=999
MANUALLY_ADDED=true" > /tmp/drift-config.txt

cat /tmp/drift-config.txt
```

## Detect drift

```bash
# -refresh-only shows ONLY what drifted, not other config changes
terraform plan -refresh-only
```

The plan shows Terraform detected the real file differs from what state records.

## Option 1: Accept drift — update state to match reality

```bash
terraform apply -refresh-only
# Terraform updates its state to record the file's new content
# The config still says the old content — next regular plan will show a change
terraform plan
```

## Option 2: Revert drift — enforce the original config

```bash
# Regular apply reverts drift back to what the config declares
terraform apply -auto-approve
cat /tmp/drift-config.txt   # content restored to config values
terraform plan               # should show: No changes
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-drift && cd /root/tf-drift

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "app_config" {
  filename = "/tmp/drift-config.txt"
  content  = "version=1.0\nmode=production\n"
}
EOF

terraform init && terraform apply -auto-approve

# Introduce drift
echo "DRIFTED=true" > /tmp/drift-config.txt

# Detect
terraform plan -refresh-only

# Revert drift
terraform apply -auto-approve
cat /tmp/drift-config.txt
terraform plan
```

</p>
</details>
