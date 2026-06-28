# Advanced Configuration: Conditions, Sensitive Data, and Logging

## Custom Validation Conditions

Terraform provides three mechanisms for validating infrastructure:

### 1. Variable `validation` Block
Validates input values before any resource is created. Added in Terraform 0.13.

```hcl
variable "port" {
  type = number
  validation {
    condition     = var.port >= 1024
    error_message = "Port must be >= 1024."
  }
}
```

### 2. `precondition` and `postcondition` Blocks
- **`precondition`**: Runs before the resource is created/updated — validates inputs and state
- **`postcondition`**: Runs after the resource is created/updated — validates the result

Both are lifecycle conditions on a specific resource.

### 3. `check` Block (Terraform 1.5+)
Validates assertions about infrastructure that produce **warnings**, not errors. Unlike preconditions/postconditions, a failing `check` does NOT stop the apply — it just reports a warning.

## Sensitive Data

Mark variables and outputs as `sensitive = true` to prevent them from appearing in plan/apply output and logs.

- Sensitive values are stored in state in plain text — protect state file access
- Use `nonsensitive()` to explicitly reveal a sensitive value when needed

## Verbose Logging

Control Terraform's log verbosity with environment variables:

| Variable | Purpose |
|----------|---------|
| `TF_LOG` | Log level: `TRACE`, `DEBUG`, `INFO`, `WARN`, `ERROR` |
| `TF_LOG_PATH` | Write logs to a file instead of stderr |
| `TF_LOG_CORE` | Log level for Terraform core only |
| `TF_LOG_PROVIDER` | Log level for provider plugins only |

> **Exam objectives covered:** 4g, 4h, 7c
