# IaC Concepts and Terraform Basics

## What is Infrastructure as Code (IaC)?

Infrastructure as Code is the practice of managing and provisioning infrastructure through machine-readable configuration files rather than through manual processes.

### Key Benefits of IaC

- **Consistency** — same configuration produces the same result every time
- **Version control** — infrastructure changes are tracked alongside application code
- **Automation** — no manual clicks in a UI; everything is repeatable
- **Collaboration** — teams review infrastructure changes via pull requests
- **Self-documenting** — the configuration files describe exactly what exists

### Why Terraform?

Terraform is a **provider-agnostic** IaC tool — it manages resources across AWS, Azure, GCP, Kubernetes, and hundreds of other platforms using the same workflow and language (HCL). This means:

- **Multi-cloud**: provision resources on multiple clouds from a single config
- **Hybrid cloud**: manage both on-prem and cloud resources together
- **Service-agnostic**: providers exist for databases, DNS, monitoring, and more

### The Terraform Workflow

```
Write → Plan → Apply
```

1. **Write** — author `.tf` configuration files describing desired state
2. **Plan** — preview changes Terraform will make (`terraform plan`)
3. **Apply** — make the changes real (`terraform apply`)

## In This Exercise

You will use the `hashicorp/local` provider to create and manage a local file, experiencing the complete Terraform workflow without needing any cloud account.

> **Exam objectives covered:** 1a, 1b, 1c, 3a
