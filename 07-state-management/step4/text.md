# Step 4 — Local Backend and State Locking

## Task

Configure an explicit local backend and understand how state locking works.

### Part A: Explicit local backend configuration

The default behavior (no `backend` block) uses the local backend with `terraform.tfstate` in the working directory. You can configure it explicitly:

```bash
mkdir -p /root/tf-state-backend && cd /root/tf-state-backend

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }

  backend "local" {
    path = "/root/tf-state-backend/custom.tfstate"
  }
}

resource "local_file" "example" {
  filename = "/tmp/backend-test.txt"
  content  = "Using explicit local backend\n"
}
EOF

terraform init
terraform apply -auto-approve

# State is now in the custom path
ls -la /root/tf-state-backend/custom.tfstate
```

### Part B: Understanding state locking

During any write operation, Terraform creates a lock file:

```bash
# Simulate what happens during a long apply
# In a real apply, .terraform.tfstate.lock.info would appear

# Let's look at the lock file format
cat > /tmp/lock-example.json << 'EOF'
{
  "ID": "a3f4e2d1-...",
  "Operation": "OperationTypeApply",
  "Info": "",
  "Who": "root@killercoda",
  "Version": "1.5.0",
  "Created": "2024-01-01T00:00:00Z",
  "Path": "terraform.tfstate"
}
EOF
cat /tmp/lock-example.json
```

### Part C: State locking with concurrent operations

```bash
cd /root/tf-state-backend

# Force-unlock (used when a lock is stuck after a failed operation)
# This shows the command format — you'd use the lock ID from the lock file
terraform force-unlock --help

# Check state backend type
terraform providers
```

### Remote backends (conceptual)

For team environments, use a remote backend that supports locking:

```hcl
# Example: S3 backend with DynamoDB locking (AWS)
backend "s3" {
  bucket         = "my-terraform-state"
  key            = "prod/terraform.tfstate"
  region         = "us-east-1"
  dynamodb_table = "terraform-state-lock"
}

# Example: HCP Terraform (no credentials needed for the backend itself)
backend "remote" {
  organization = "my-org"
  workspaces { name = "my-workspace" }
}
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-state-backend && cd /root/tf-state-backend

cat > main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
  backend "local" {
    path = "/root/tf-state-backend/custom.tfstate"
  }
}
resource "local_file" "example" {
  filename = "/tmp/backend-test.txt"
  content  = "Using explicit local backend\n"
}
EOF

terraform init
terraform apply -auto-approve
ls -la /root/tf-state-backend/custom.tfstate
```

</p>
</details>
