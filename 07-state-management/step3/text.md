# Step 3 — Manipulate State: mv and rm

## Task

Use `terraform state mv` to rename a resource and `terraform state rm` to remove a resource from state tracking.

```bash
cd /root/tf-state
```

### Part A: Rename a resource with `terraform state mv`

Scenario: You want to rename `local_file.beta` to `local_file.primary` in your configuration. Without `state mv`, Terraform would destroy the old resource and create a new one. With `state mv`, it just updates the state mapping.

```bash
# Step 1: Rename in state first
terraform state mv local_file.beta local_file.primary

# Step 2: Update the configuration to match
sed -i 's/resource "local_file" "beta"/resource "local_file" "primary"/' main.tf

# Step 3: Plan — should show no changes
terraform plan

# Verify
terraform state list
```

### Part B: Remove a resource from state with `terraform state rm`

Scenario: You want to stop managing `local_file.gamma` with Terraform (hand it off to another tool, or just un-track it). The real file should NOT be deleted.

```bash
# Before: file exists and is in state
ls /tmp/state-gamma.txt
terraform state list | grep gamma

# Remove from state (does NOT delete the actual file)
terraform state rm local_file.gamma

# After: file still exists but Terraform no longer tracks it
ls /tmp/state-gamma.txt
terraform state list | grep gamma || echo "No longer tracked"

# Also remove from main.tf to avoid Terraform trying to re-create it
sed -i '/resource "local_file" "gamma"/,/^}/d' main.tf
terraform plan   # should show no changes
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-state

# mv: rename beta to primary
terraform state mv local_file.beta local_file.primary
sed -i 's/resource "local_file" "beta"/resource "local_file" "primary"/' main.tf
terraform plan

# rm: remove gamma from state tracking
terraform state rm local_file.gamma
ls /tmp/state-gamma.txt  # still exists!
terraform state list

# Remove gamma from config
sed -i '/resource "local_file" "gamma"/,/^}/d' main.tf
terraform plan
```

</p>
</details>
