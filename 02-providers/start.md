# Terraform Providers

## What are Providers?

Providers are **plugins** that allow Terraform to interact with external APIs. Each provider is maintained independently and published on the [Terraform Registry](https://registry.terraform.io/).

### How Terraform Uses Providers

1. You declare providers in the `required_providers` block
2. `terraform init` downloads the provider plugins into `.terraform/providers/`
3. Terraform uses the plugin to make API calls when you run `plan`/`apply`

### Provider Version Constraints

You control which provider versions Terraform can use:

| Constraint | Meaning |
|------------|---------|
| `= 2.4.0` | Exactly version 2.4.0 |
| `>= 2.0` | 2.0 or newer |
| `~> 2.4` | >= 2.4, < 3.0 (patch updates only within major version) |
| `~> 2.4.0` | >= 2.4.0, < 2.5.0 (patch updates only) |
| `>= 2.0, < 3.0` | Range constraint |

### The Dependency Lock File

The `.terraform.lock.hcl` file records the exact provider version selected during `init`. It should be committed to version control so that all team members use the same provider version.

## In This Exercise

You will configure version constraints, inspect the lock file, and use two providers (`hashicorp/local` and `hashicorp/random`) together in one configuration.

> **Exam objectives covered:** 2a, 2b, 2c
