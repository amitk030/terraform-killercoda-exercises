# Well Done!

You have completed the **Terraform Providers** exercise.

## Key Takeaways

- Providers are plugins that extend Terraform to manage specific infrastructure APIs
- Use `required_providers` to declare provider sources and version constraints
- `terraform init` downloads providers; `terraform init -upgrade` fetches newer allowed versions
- The `.terraform.lock.hcl` lock file pins exact provider versions — commit it to version control
- Multiple providers can coexist in a single configuration
- The `alias` meta-argument allows using the same provider multiple times with different configurations

## Essential Commands

| Command | Purpose |
|---------|---------|
| `terraform init` | Download providers declared in configuration |
| `terraform init -upgrade` | Upgrade providers to newest allowed version |
| `terraform providers` | Show providers required by configuration |
| `terraform version` | Show Terraform and all provider versions |

## Version Constraint Quick Reference

| Constraint | Meaning |
|------------|---------|
| `~> 2.4` | >= 2.4, < 3.0 |
| `~> 2.4.0` | >= 2.4.0, < 2.5.0 |
| `>= 2.0, < 3.0` | Explicit range |

## References

- [Provider Requirements](https://developer.hashicorp.com/terraform/language/providers/requirements)
- [Dependency Lock File](https://developer.hashicorp.com/terraform/language/files/dependency-lock)
- [Terraform Registry](https://registry.terraform.io/)
