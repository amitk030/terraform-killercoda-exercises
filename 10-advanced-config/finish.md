# Well Done!

You have completed the **Advanced Configuration** exercise — and the full Terraform Associate 004 exercise series!

## Key Takeaways

### Custom Conditions
- `variable validation` — validates input values before any plan/apply
- `precondition` — validates state/inputs before a specific resource is touched
- `postcondition` — validates resource attributes after creation
- `check` block — validates infrastructure assumptions as non-blocking warnings

### Sensitive Data
- `sensitive = true` on variables/outputs redacts them from CLI output
- Sensitive values ARE stored in state in plain text — secure your state backend
- `nonsensitive()` overrides sensitivity when you need to display a value
- `TF_VAR_` env vars are the safest way to pass secrets to Terraform

### Logging
- `TF_LOG=DEBUG terraform plan` shows detailed logs on stderr
- `TF_LOG_PATH=/path/to/file` redirects logs to a file
- Log levels in order: `TRACE` > `DEBUG` > `INFO` > `WARN` > `ERROR`
- `TF_LOG_CORE` and `TF_LOG_PROVIDER` allow selective logging

## Exam Areas You've Covered

All 10 exercises together cover objectives 1a through 7c from the Terraform Associate 004 exam. Review the topics where you needed to look at solutions the most.

## HCP Terraform (Objectives 8a–8d)

These objectives require an HCP Terraform account. Key concepts to know:
- Workspaces organize infrastructure into logical units
- Remote state and remote operations run `plan`/`apply` on HCP servers
- Policy enforcement uses Sentinel or OPA
- Variable sets share variables across multiple workspaces
- Dynamic credentials avoid storing static cloud provider credentials

## References

- [Custom Conditions](https://developer.hashicorp.com/terraform/language/expressions/custom-conditions)
- [Check Blocks](https://developer.hashicorp.com/terraform/language/checks)
- [Sensitive Values](https://developer.hashicorp.com/terraform/language/values/variables#suppressing-values-in-cli-output)
- [Debugging Terraform](https://developer.hashicorp.com/terraform/internals/debugging)
- [Exam Content List](https://developer.hashicorp.com/terraform/tutorials/certification-004/associate-review-004)
