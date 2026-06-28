# Well Done!

You have completed the **IaC Concepts and Terraform Basics** exercise.

## Key Takeaways

- Infrastructure as Code means declaring *what* you want, not *how* to build it
- Terraform uses **HCL** (HashiCorp Configuration Language) to describe resources
- The core workflow is **Write → Plan → Apply**
- Terraform tracks what it has created in a **state file** (`terraform.tfstate`)
- The same configuration always produces the same infrastructure

## Essential Commands

| Command | Purpose |
|---------|---------|
| `terraform init` | Download providers and initialize the working directory |
| `terraform plan` | Preview what changes Terraform will make |
| `terraform apply` | Apply the configuration (create/update/delete resources) |
| `terraform destroy` | Destroy all resources managed by this configuration |
| `terraform show` | Display the current state |

## Next Steps

- **Exercise 02** — Providers: versioning, multiple providers
- **Exercise 03** — Core Workflow: validate, fmt, plan files, destroy

## References

- [What is Terraform?](https://developer.hashicorp.com/terraform/intro)
- [Core Terraform Workflow](https://developer.hashicorp.com/terraform/intro/core-workflow)
- [Local Provider Docs](https://registry.terraform.io/providers/hashicorp/local/latest/docs)
