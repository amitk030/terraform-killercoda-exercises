# Well Done!

You have completed the **Terraform State Management** exercise.

## Key Takeaways

- The state file is Terraform's record of all managed resources — treat it as source of truth
- Never edit the state file manually — use `terraform state` subcommands
- `terraform state mv` renames a resource in state without destroying the real infrastructure
- `terraform state rm` removes a resource from state tracking (infrastructure remains)
- State locking prevents concurrent modifications — always use a locking-capable backend in teams
- The local backend uses a filesystem lock (`.terraform.tfstate.lock.info`)
- Remote backends (S3, GCS, HCP Terraform) provide shared state + locking for teams

## State CLI Quick Reference

```bash
terraform state list                      # list all resources
terraform state show aws_instance.web     # show resource details
terraform state mv old.name new.name      # rename in state
terraform state rm aws_instance.old       # remove from state
terraform state pull                      # output state JSON
terraform state pull > backup.tfstate     # backup state
terraform show                            # show all state (human-readable)
terraform show -json | python3 -m json.tool  # pretty-print JSON
```

## References

- [Purpose of Terraform State](https://developer.hashicorp.com/terraform/language/state/purpose)
- [State Storage and Locking](https://developer.hashicorp.com/terraform/language/state/backends)
- [Local Backend](https://developer.hashicorp.com/terraform/language/backend/local)
- [State Command](https://developer.hashicorp.com/terraform/cli/commands/state)
