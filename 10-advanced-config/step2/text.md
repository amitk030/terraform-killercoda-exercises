# Step 2 — Check Blocks

## Task

Add a `check` block to validate infrastructure assumptions as non-blocking warnings.

Unlike `precondition`/`postcondition` which stop an apply on failure, a `check` block **only warns** — the apply succeeds even if the assertion fails.

Add to `/root/tf-advanced/main.tf`:

```hcl
variable "expected_content_prefix" {
  type    = string
  default = "[application]"
}

# check block — validates assumptions, never blocks apply
check "config_content_check" {
  assert {
    condition     = startswith(local_file.app_config.content, var.expected_content_prefix)
    error_message = "WARNING: Config file does not start with expected prefix '${var.expected_content_prefix}'. Found: ${substr(local_file.app_config.content, 0, 20)}"
  }
}

check "config_file_not_empty" {
  assert {
    condition     = length(local_file.app_config.content) > 10
    error_message = "WARNING: Config file content is suspiciously short (${length(local_file.app_config.content)} chars)"
  }
}
```

Test with passing checks:

```bash
cd /root/tf-advanced
terraform apply -auto-approve
# Should succeed, checks pass silently
```

Test with a failing check (check warns but does NOT fail):

```bash
# Pass a prefix that doesn't match
terraform apply -auto-approve -var='expected_content_prefix=[wrong_section]'
# Notice: apply SUCCEEDS but shows a warning about the check
```

### When to use check blocks

Use `check` for:
- Validating HTTP endpoints are reachable
- Ensuring tag conventions are followed
- Verifying resource configuration meets operational standards

These are "soft constraints" — violations are noted but don't stop deployments.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-advanced

cat >> main.tf << 'EOF'

variable "expected_content_prefix" {
  type    = string
  default = "[application]"
}

check "config_content_check" {
  assert {
    condition     = startswith(local_file.app_config.content, var.expected_content_prefix)
    error_message = "Config file does not start with expected prefix."
  }
}

check "config_file_not_empty" {
  assert {
    condition     = length(local_file.app_config.content) > 10
    error_message = "Config file content is too short."
  }
}
EOF

terraform apply -auto-approve

# Test failing check (apply still succeeds)
terraform apply -auto-approve -var='expected_content_prefix=[wrong]'
```

</p>
</details>
