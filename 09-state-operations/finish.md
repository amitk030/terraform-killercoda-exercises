# Well Done!

You have completed the **State Operations** exercise.

## Key Takeaways

- `terraform import` brings existing resources under Terraform management — you still need to write the `resource` block
- The declarative `import {}` block (Terraform 1.5+) is the modern way to import
- Resource drift happens when someone changes infrastructure outside of Terraform
- `terraform plan -refresh-only` shows drift without showing config changes
- `terraform apply -refresh-only` accepts drift (updates state to match reality)
- `terraform apply` (without refresh-only) reverts drift (brings reality back to config)
- The `moved {}` block is the declarative, reviewable replacement for `terraform state mv`
- The `removed {}` block declaratively removes a resource from state without destroying it

## Import Quick Reference

```bash
# Legacy import command
terraform import local_file.example /path/to/file

# Generate config for import (Terraform 1.5+)
terraform plan -generate-config-out=generated.tf
```

## Drift Detection Quick Reference

```bash
terraform plan                  # shows all changes including drift
terraform plan -refresh-only    # shows ONLY drift
terraform apply -refresh-only   # accept drift (update state)
terraform apply                 # revert drift (enforce config)
```

## References

- [Import Existing Resources](https://developer.hashicorp.com/terraform/cli/import/usage)
- [Manage Resource Drift](https://developer.hashicorp.com/terraform/tutorials/state/resource-drift)
- [Moved Block](https://developer.hashicorp.com/terraform/language/moved)
- [Removed Block](https://developer.hashicorp.com/terraform/language/removed)
