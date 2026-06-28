# Step 4 — Module Sources and Versioning

## Task

Understand the different module source types and practice version pinning.

### Module source types

```bash
cd /root/tf-modules
```

**Local path** (what you've been using):
```hcl
module "example" {
  source = "./modules/file-generator"
}
```

**Terraform Registry** (public modules — no credentials needed to browse):
```hcl
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"  # required for registry modules
}
```

**Git URL:**
```hcl
module "consul" {
  source = "git::https://github.com/hashicorp/consul.git//modules/consul-cluster"
  # Pin to a specific tag
  source = "git::https://github.com/hashicorp/consul.git//modules/consul-cluster?ref=v0.1.0"
}
```

### Practice: version constraint for a local module

Create a new config that documents version pinning (local modules don't support versions, but registry modules do):

```bash
cat > /root/tf-modules/registry-example.tf << 'EOF'
# NOTE: This configuration DEMONSTRATES the syntax only.
# It is NOT applied because the modules require cloud credentials.
# The version argument only works for Terraform Registry modules.

# Correct: pin to a minor version (allow patch updates)
# module "vpc" {
#   source  = "terraform-aws-modules/vpc/aws"
#   version = "~> 5.0"
# }

# Also valid:
# version = ">= 5.0, < 6.0"
# version = "= 5.1.4"   (exact version)
EOF

# For local modules, version is NOT supported
cat > /tmp/local-module-note.txt << 'EOF'
Local module version facts:
- Local modules (source = "./path") do NOT support version constraints
- Version pinning is only for Terraform Registry and Git sources
- For local modules: use file paths and rely on Git tags/branches instead
EOF
cat /tmp/local-module-note.txt
```

### Explore the Terraform Registry (read-only)

```bash
# View module information via the Registry API (no credentials needed)
curl -s "https://registry.terraform.io/v1/modules/hashicorp/consul/aws/versions" \
  | python3 -m json.tool 2>/dev/null | grep '"version"' | head -5 || \
  echo "Note: curl to registry may not be available in this environment"
```

### When `terraform init` downloads modules

After adding a registry module block, `terraform init` will:
1. Download the module source into `.terraform/modules/`
2. Record the module in `.terraform/modules/modules.json`

```bash
ls .terraform/modules/ 2>/dev/null || echo "No registry modules downloaded yet"
cat .terraform/modules/modules.json 2>/dev/null | python3 -m json.tool
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-modules

cat > /tmp/local-module-note.txt << 'EOF'
Local modules do not support version constraints.
Version pinning works only for Terraform Registry modules.
EOF

cat /tmp/local-module-note.txt

# Show the modules.json for current local module
cat .terraform/modules/modules.json | python3 -m json.tool
```

</p>
</details>
