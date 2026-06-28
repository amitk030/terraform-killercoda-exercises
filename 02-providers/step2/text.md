# Step 2 — Inspect the Dependency Lock File

## Task

Read and understand the `.terraform.lock.hcl` file, then practice upgrading a provider version.

```bash
cd /root/tf-providers
cat .terraform.lock.hcl
```

### Lock file anatomy

You will see something like:

```hcl
provider "registry.terraform.io/hashicorp/random" {
  version     = "3.5.1"
  constraints = "~> 3.5"
  hashes = [
    "h1:...",
    "zh:...",
  ]
}
```

| Field | Meaning |
|-------|---------|
| `version` | The **exact** version that was selected |
| `constraints` | The constraints from your `required_providers` |
| `hashes` | Cryptographic checksums to verify the provider binary |

### Check current provider versions

```bash
terraform version
terraform providers
```

### Practice: relax the constraint and upgrade

Update `main.tf` to allow newer patch versions, then upgrade:

```bash
# Change version = "~> 3.5" to version = ">= 3.5"
sed -i 's/version = "~> 3.5"/version = ">= 3.5"/' main.tf

# Fetch the newest allowed version
terraform init -upgrade

# View the updated lock file
cat .terraform.lock.hcl
```

The lock file now shows the newer version but the constraint in `main.tf` governs what's allowed.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-providers
cat .terraform.lock.hcl
terraform version
terraform providers

sed -i 's/version = "~> 3.5"/version = ">= 3.5"/' main.tf
terraform init -upgrade
cat .terraform.lock.hcl
```

</p>
</details>
