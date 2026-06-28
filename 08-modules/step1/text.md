# Step 1 — Create a Local Module

## Task

Create a reusable `file-generator` module that creates a file with configurable content.

```bash
mkdir -p /root/tf-modules/modules/file-generator
cd /root/tf-modules
```

### Create the module files

**`modules/file-generator/variables.tf`** — defines what the module accepts:

```bash
cat > /root/tf-modules/modules/file-generator/variables.tf << 'EOF'
variable "filename" {
  type        = string
  description = "Destination path for the generated file"
}

variable "content" {
  type        = string
  description = "Content to write into the file"
}

variable "file_permission" {
  type        = string
  description = "Unix file permissions"
  default     = "0644"
}

variable "label" {
  type        = string
  description = "A label to identify this file in outputs"
}
EOF
```

**`modules/file-generator/main.tf`** — the module's resources:

```bash
cat > /root/tf-modules/modules/file-generator/main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}

resource "local_file" "generated" {
  filename        = var.filename
  content         = var.content
  file_permission = var.file_permission
}
EOF
```

**`modules/file-generator/outputs.tf`** — what the module exposes:

```bash
cat > /root/tf-modules/modules/file-generator/outputs.tf << 'EOF'
output "filepath" {
  description = "The full path of the created file"
  value       = local_file.generated.filename
}

output "label" {
  description = "The label passed to this module"
  value       = var.label
}

output "content_length" {
  description = "Length of file content in bytes"
  value       = length(var.content)
}
EOF
```

Verify the module structure:

```bash
find /root/tf-modules/modules -type f
```

<details><summary>Solution</summary>
<p>

```bash
mkdir -p /root/tf-modules/modules/file-generator

cat > /root/tf-modules/modules/file-generator/variables.tf << 'EOF'
variable "filename"        { type = string }
variable "content"         { type = string }
variable "file_permission" { type = string; default = "0644" }
variable "label"           { type = string }
EOF

cat > /root/tf-modules/modules/file-generator/main.tf << 'EOF'
terraform {
  required_providers {
    local = { source = "hashicorp/local", version = "~> 2.0" }
  }
}
resource "local_file" "generated" {
  filename        = var.filename
  content         = var.content
  file_permission = var.file_permission
}
EOF

cat > /root/tf-modules/modules/file-generator/outputs.tf << 'EOF'
output "filepath"       { value = local_file.generated.filename }
output "label"          { value = var.label }
output "content_length" { value = length(var.content) }
EOF

find /root/tf-modules/modules -type f
```

</p>
</details>
