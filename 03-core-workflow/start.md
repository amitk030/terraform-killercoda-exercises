# Core Terraform Workflow

## The Six Essential CLI Commands

| Command | Purpose |
|---------|---------|
| `terraform init` | Initialize directory, download providers |
| `terraform validate` | Check configuration for syntax/logic errors |
| `terraform plan` | Preview changes without applying |
| `terraform apply` | Create/update/delete resources |
| `terraform fmt` | Format `.tf` files to canonical style |
| `terraform destroy` | Remove all managed resources |

## Command Details

### `terraform init`
- Downloads provider plugins into `.terraform/`
- Creates the dependency lock file `.terraform.lock.hcl`
- Use `-upgrade` to update providers to newest allowed version
- Use `-backend-config` to supply backend configuration

### `terraform validate`
- Checks that configuration is syntactically valid and internally consistent
- Does NOT check against remote APIs — use it before `plan` to catch errors early
- Returns a machine-readable JSON result with `-json` flag

### `terraform plan`
- Shows what Terraform will do (add/change/destroy)
- Use `-out=<file>` to save the plan for later deterministic apply
- Saved plans ensure exactly what was reviewed gets applied

### `terraform fmt`
- Rewrites `.tf` files to canonical HCL formatting style
- Use `-recursive` to format all files in subdirectories
- Use `-check` (in CI) to fail if files are not already formatted
- Use `-diff` to see what would change

### `terraform destroy`
- Equivalent to `terraform apply -destroy`
- Requires explicit confirmation (or `-auto-approve` to skip)
- Only destroys resources managed by the current state file

## In This Exercise

You will practice each CLI command in sequence using the `hashicorp/local` and `hashicorp/random` providers.

> **Exam objectives covered:** 3b, 3c, 3d, 3e, 3f, 3g
