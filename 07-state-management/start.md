# Terraform State Management

## What is Terraform State?

Terraform stores information about managed resources in a **state file** (`terraform.tfstate`). This file is the single source of truth for what Terraform knows about your infrastructure.

### Purpose of State

1. **Mapping** — maps configuration (`.tf` files) to real infrastructure
2. **Metadata** — stores resource attributes and dependencies
3. **Performance** — caches resource attributes to avoid querying APIs on every run
4. **Collaboration** — when stored remotely, allows teams to share state

### State File Structure

The state file is a JSON document containing:
- Terraform version
- A list of all managed resources and their current attribute values
- Outputs

### Local vs Remote Backend

| | Local Backend | Remote Backend |
|--|--|--|
| Location | `terraform.tfstate` in workspace | S3, GCS, Azure Blob, HCP Terraform |
| State locking | File-system lock | Provider-specific lock (DynamoDB, etc.) |
| Team collaboration | Not supported | Supported |
| Default | Yes | Requires `backend` block |

### State Locking

Terraform locks state during write operations (plan, apply, destroy) to prevent concurrent modifications that could corrupt state. With the local backend, a `.terraform.tfstate.lock.info` file is created during operations.

## State CLI Commands

| Command | Purpose |
|---------|---------|
| `terraform state list` | List all resources in state |
| `terraform state show <addr>` | Show attributes of a specific resource |
| `terraform state mv <src> <dst>` | Rename/move a resource in state |
| `terraform state rm <addr>` | Remove a resource from state (without destroying it) |
| `terraform state pull` | Output current state JSON |
| `terraform state push` | Replace state with a local file |

> **Exam objectives covered:** 2d, 6a, 6b, 7b
