# Terraform Associate 004 — Killercoda Exercises

Hands-on Killercoda exercises for the **HashiCorp Certified: Terraform Associate (004)** exam.

All exercises run on a plain Ubuntu environment with **no cloud credentials required**. They use only credential-free providers:
- `hashicorp/local` — manage local files
- `hashicorp/random` — generate random values
- `hashicorp/null` — null resources for dependency demos
- `hashicorp/tls` — generate TLS keys/certs locally
- `hashicorp/time` — time-based resources

## Exercises

| # | Topic | Exam Objectives |
|---|-------|-----------------|
| [01](./01-iac-and-basics/) | IaC Concepts & Basics | 1a, 1b, 1c, 3a |
| [02](./02-providers/) | Providers | 2a, 2b, 2c |
| [03](./03-core-workflow/) | Core Workflow | 3b, 3c, 3d, 3e, 3f, 3g |
| [04](./04-variables-outputs/) | Variables & Outputs | 4c, 4d |
| [05](./05-resources-data-sources/) | Resources & Data Sources | 4a, 4b, 4f |
| [06](./06-functions-expressions/) | Functions & Expressions | 4e |
| [07](./07-state-management/) | State Management | 2d, 6a, 6b, 7b |
| [08](./08-modules/) | Modules | 5a, 5b, 5c, 5d |
| [09](./09-state-operations/) | State Operations | 6d, 7a |
| [10](./10-advanced-config/) | Advanced Configuration | 4g, 4h, 7c |

## Exam Objectives Coverage

| Objective | Topic | Covered |
|-----------|-------|---------|
| 1a | Explain what IaC is | ✅ Exercise 01 |
| 1b | Advantages of IaC patterns | ✅ Exercise 01 |
| 1c | Multi-cloud, hybrid cloud workflows | ✅ Exercise 01 |
| 2a | Install and version Terraform providers | ✅ Exercise 02 |
| 2b | How Terraform uses providers | ✅ Exercise 02 |
| 2c | Write config using multiple providers | ✅ Exercise 02 |
| 2d | How Terraform manages state | ✅ Exercise 07 |
| 3a | Describe the Terraform workflow | ✅ Exercise 01 |
| 3b | Initialize a working directory | ✅ Exercise 03 |
| 3c | Validate a configuration | ✅ Exercise 03 |
| 3d | Generate and review an execution plan | ✅ Exercise 03 |
| 3e | Apply changes | ✅ Exercise 03 |
| 3f | Destroy infrastructure | ✅ Exercise 03 |
| 3g | Format and style adjustments | ✅ Exercise 03 |
| 4a | Resources and data blocks | ✅ Exercise 05 |
| 4b | Cross-resource references | ✅ Exercise 05 |
| 4c | Variables and outputs | ✅ Exercise 04 |
| 4d | Complex types | ✅ Exercise 04 |
| 4e | Functions and expressions | ✅ Exercise 06 |
| 4f | Resource dependencies | ✅ Exercise 05 |
| 4g | Custom conditions | ✅ Exercise 10 |
| 4h | Sensitive data | ✅ Exercise 10 |
| 5a | Module sources | ✅ Exercise 08 |
| 5b | Variable scope in modules | ✅ Exercise 08 |
| 5c | Use modules in configuration | ✅ Exercise 08 |
| 5d | Module versions | ✅ Exercise 08 |
| 6a | Local backend | ✅ Exercise 07 |
| 6b | State locking | ✅ Exercise 07 |
| 6c | Remote state backend config | ⚠️ Conceptual only (requires cloud) |
| 6d | Resource drift | ✅ Exercise 09 |
| 7a | Import existing infrastructure | ✅ Exercise 09 |
| 7b | CLI state inspection | ✅ Exercise 07 |
| 7c | Verbose logging | ✅ Exercise 10 |
| 8a–8d | HCP Terraform | ⚠️ Conceptual only (requires account) |

## Reference

- [Terraform Associate 004 Exam Content List](https://developer.hashicorp.com/terraform/tutorials/certification-004/associate-review-004)
- [Terraform Documentation](https://developer.hashicorp.com/terraform/docs)
