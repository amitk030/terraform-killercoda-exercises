# Step 5 — Destroy Infrastructure

## Task

Use `terraform destroy` to remove all managed resources.

```bash
cd /root/tf-workflow

# Preview what will be destroyed
terraform plan -destroy

# Destroy all resources (with confirmation prompt)
terraform destroy
```

Type `yes` when prompted, or use `-auto-approve` to skip:

```bash
terraform destroy -auto-approve
```

### What happens during destroy?

1. Terraform reads the state file to determine what it manages
2. It creates a destroy plan (same as `terraform plan -destroy`)
3. It destroys resources in the correct order (reverse dependency order)
4. It removes the destroyed resources from the state file

### Verify the cleanup

```bash
# State file should now be empty
cat terraform.tfstate

# Managed file should be gone
ls /tmp/greeting.txt 2>/dev/null && echo "still exists" || echo "successfully deleted"
```

### Important notes

- `terraform destroy` only destroys resources in the **current state file**
- Resources created manually (outside Terraform) are not affected
- After destroy, the state file still exists but is empty

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-workflow

# Preview destroy
terraform plan -destroy

# Destroy
terraform destroy -auto-approve

# Verify
cat terraform.tfstate
ls /tmp/greeting.txt 2>/dev/null || echo "File successfully deleted"
```

</p>
</details>
