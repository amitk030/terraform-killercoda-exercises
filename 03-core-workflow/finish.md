# Well Done!

You have completed the **Core Terraform Workflow** exercise.

## Key Takeaways

- `terraform init` must be run before any other commands; always re-run after adding new providers
- `terraform validate` catches errors before a plan/apply; use it in CI pipelines
- `terraform plan -out=tfplan` saves the plan; `terraform apply tfplan` executes it exactly as reviewed
- `terraform fmt` enforces consistent code style; use `-check` in CI to enforce formatting as a gate
- `terraform destroy` removes all resources in state; always review the plan before confirming
- The `-auto-approve` flag skips confirmation prompts — use with caution in production

## CLI Quick Reference

```bash
terraform init                    # initialize
terraform init -upgrade           # upgrade providers
terraform validate                # validate syntax
terraform validate -json          # machine-readable output
terraform plan                    # preview changes
terraform plan -out=tfplan        # save plan
terraform apply                   # apply (interactive)
terraform apply -auto-approve     # apply (no prompt)
terraform apply tfplan            # apply saved plan
terraform fmt                     # format files
terraform fmt -recursive          # format all subdirectories
terraform fmt -check              # exit 1 if not formatted (CI use)
terraform destroy                 # destroy all resources
terraform apply -destroy          # same as destroy
```

## References

- [Command: init](https://developer.hashicorp.com/terraform/cli/commands/init)
- [Command: validate](https://developer.hashicorp.com/terraform/cli/commands/validate)
- [Command: plan](https://developer.hashicorp.com/terraform/cli/commands/plan)
- [Command: apply](https://developer.hashicorp.com/terraform/cli/commands/apply)
- [Command: fmt](https://developer.hashicorp.com/terraform/cli/commands/fmt)
- [Command: destroy](https://developer.hashicorp.com/terraform/cli/commands/destroy)
