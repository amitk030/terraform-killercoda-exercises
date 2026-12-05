# State Operations: Import, Drift, and Refactoring

## Importing Existing Infrastructure

When resources were created outside of Terraform (manually, by another tool, or before you started using Terraform), you can bring them under management using `terraform import`.

```bash
terraform import <resource_address> <resource_id>
```

**Important:** `import` only adds the resource to state — you must also write the matching `resource` block in your configuration. Not all resources support import — it depends on the provider.

### Terraform 1.5+ Import Block

A newer declarative approach uses an `import` block in configuration:

```hcl
import {
  to = random_string.app_id
  id = "abc12345"
}
```

## Resource Drift

**Drift** occurs when the real infrastructure differs from what Terraform's state file records. This happens when someone modifies a resource outside of Terraform.

### Detecting Drift

```bash
terraform plan      # shows drift as changes
terraform plan -refresh-only   # shows ONLY drift, no config changes
```

### Remediating Drift

```bash
# Option 1: Accept the drift (update state to match reality)
terraform apply -refresh-only

# Option 2: Revert the drift (bring reality back to match config)
terraform apply
```

## State Refactoring Blocks

### `moved` Block
Renames or moves a resource in state without destroying/recreating it. The equivalent of `terraform state mv` but declarative and reviewable in a plan.

### `removed` Block
Removes a resource from state without destroying the real infrastructure. Added in Terraform 1.7.

> **Exam objectives covered:** 6d, 7a
