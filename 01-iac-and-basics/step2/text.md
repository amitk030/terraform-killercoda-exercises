# Step 2 — Initialize the Working Directory

## Task

Run `terraform init` to download the `local` provider and prepare the working directory.

```bash
cd /root/tf-basics
terraform init
```

### What happens during `terraform init`?

1. Terraform reads the `required_providers` block in your configuration
2. It downloads the specified provider plugin from the Terraform Registry
3. It creates a `.terraform/` directory to store the provider binary
4. It creates a `.terraform.lock.hcl` file that records the exact provider version selected

### Explore the results

After init completes, inspect what was created:

```bash
# See the downloaded provider
ls .terraform/providers/

# See the lock file
cat .terraform.lock.hcl
```

The lock file pins the exact provider version and checksums — this ensures everyone on your team uses the same provider version.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-basics
terraform init

# Inspect the created files
ls -la .terraform/
cat .terraform.lock.hcl
```

</p>
</details>
