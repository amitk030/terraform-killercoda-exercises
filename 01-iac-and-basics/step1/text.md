# Step 1 — Write Your First Terraform Configuration

Terraform is being installed in the background. While it installs, read on.

## Task

Create a Terraform configuration that manages a local file. This demonstrates the **declarative** nature of IaC — you describe *what* you want, and Terraform figures out how to create it.

### Instructions

Create a directory and a configuration file:

```bash
mkdir -p /root/tf-basics && cd /root/tf-basics
```

Create the file `/root/tf-basics/main.tf` with the following content:

```hcl
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "hello" {
  filename = "/tmp/hello.txt"
  content  = "Hello, Terraform! Infrastructure as Code works."
}
```

### What each block does

- **`terraform {}`** — configures Terraform itself; here we declare the `local` provider requirement
- **`resource "local_file" "hello"`** — declares a resource of type `local_file` named `hello`
- **`filename`** — the path of the file Terraform will create
- **`content`** — the text content of that file

> **IaC principle**: You declared *what* you want (a file with specific content). Terraform will determine *how* to create it.

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-basics && cd /root/tf-basics

cat > /root/tf-basics/main.tf << 'EOF'
terraform {
  required_providers {
    local = {
      source  = "hashicorp/local"
      version = "~> 2.0"
    }
  }
}

resource "local_file" "hello" {
  filename = "/tmp/hello.txt"
  content  = "Hello, Terraform! Infrastructure as Code works."
}
EOF
```

</p>
</details>
