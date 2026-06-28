# Step 1 — Resource Block Anatomy

## Task

Create a configuration with multiple resource types and understand each part of the resource block.

```bash
mkdir -p /root/tf-resources && cd /root/tf-resources
```

Create `/root/tf-resources/main.tf`:

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
    random = {
      source  = "hashicorp/random"
      version = "~> 3.5"
    }
  }
}

# Resource with lifecycle meta-argument
resource "local_file" "config" {
  filename        = "/tmp/resource-demo.txt"
  content         = "This file is managed by Terraform"
  file_permission = "0644"

  lifecycle {
    # Prevent accidental deletion
    prevent_destroy = false
    # Recreate before destroying the old one
    create_before_destroy = true
  }
}

# Resource with count — creates 3 files
resource "local_file" "replicas" {
  count    = 3
  filename = "/tmp/replica-${count.index}.txt"
  content  = "Replica number ${count.index}"
}
```

Apply and explore:

```bash
terraform init
terraform apply -auto-approve

# List what Terraform created
terraform state list

# Inspect a specific resource
terraform state show local_file.config
terraform state show 'local_file.replicas[0]'

# See all created files
ls /tmp/replica-*.txt
cat /tmp/replica-0.txt
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-resources && cd /root/tf-resources

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local  = { source = "hashicorp/local", version = "~> 2.0" }
    random = { source = "hashicorp/random", version = "~> 3.5" }
  }
}

resource "local_file" "config" {
  filename        = "/tmp/resource-demo.txt"
  content         = "This file is managed by Terraform"
  file_permission = "0644"
  lifecycle {
    create_before_destroy = true
  }
}

resource "local_file" "replicas" {
  count    = 3
  filename = "/tmp/replica-${count.index}.txt"
  content  = "Replica number ${count.index}"
}
EOF

terraform init
terraform apply -auto-approve
terraform state list
terraform state show local_file.config
```

</p>
</details>
