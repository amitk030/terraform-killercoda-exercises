# Terraform Modules

## What are Modules?

A **module** is a container for multiple resources used together. Modules allow you to:

- **Reuse** configuration across multiple environments
- **Encapsulate** complex infrastructure into simple interfaces
- **Share** configurations with your team or the community

Every Terraform configuration is technically a module — the one in your working directory is the **root module**. Other modules you call from it are **child modules**.

## Module Structure

A module is simply a directory containing `.tf` files:

```
modules/
└── my-module/
    ├── main.tf       ← resources
    ├── variables.tf  ← input variables
    └── outputs.tf    ← output values
```

## Module Sources

The `source` argument tells Terraform where to find the module:

| Source | Example |
|--------|---------|
| Local path | `source = "./modules/my-module"` |
| Terraform Registry | `source = "hashicorp/consul/aws"` |
| GitHub | `source = "github.com/org/repo"` |
| Git URL | `source = "git::https://example.com/module.git"` |

## Variable Scope

Variables defined in a module are **scoped to that module** — they are not accessible from outside unless exposed as outputs.

- Root module variables → child module via `module` block arguments
- Child module outputs → root module via `module.<name>.<output>`
- Variables are NOT inherited automatically — every variable must be explicitly passed

## Module Versioning

For public registry modules, use `version` to pin:

```hcl
module "vpc" {
  source  = "terraform-aws-modules/vpc/aws"
  version = "~> 5.0"
}
```

> **Exam objectives covered:** 5a, 5b, 5c, 5d
