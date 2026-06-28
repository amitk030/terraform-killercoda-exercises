# Step 1 — Initialize a Working Directory

## Task

Create a configuration and run `terraform init` with various flags.

```bash
mkdir -p /root/tf-workflow && cd /root/tf-workflow
```

Create `/root/tf-workflow/main.tf`:

```hcl
terraform {
  required_version = ">= 1.0"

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

resource "random_pet" "name" {
  length    = 2
  separator = "-"
}

resource "local_file" "greeting" {
  filename = "/tmp/greeting.txt"
  content  = "Hello from ${random_pet.name.id}!"
}
```

Now initialize:

```bash
# Basic init — downloads providers
terraform init

# View what was installed
terraform version
ls .terraform/providers/registry.terraform.io/hashicorp/
```

### Notes on `terraform init` flags

- `-upgrade`: upgrade locked providers to the newest allowed version
- `-backend=false`: skip backend initialization
- `-reconfigure`: reconfigure the backend (force re-initialization)
- `-migrate-state`: migrate state from one backend to another

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-workflow && cd /root/tf-workflow

cat > main.tf << 'EOF'
terraform {
  required_version = ">= 1.0"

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

resource "random_pet" "name" {
  length    = 2
  separator = "-"
}

resource "local_file" "greeting" {
  filename = "/tmp/greeting.txt"
  content  = "Hello from ${random_pet.name.id}!"
}
EOF

terraform init
terraform version
```

</p>
</details>
