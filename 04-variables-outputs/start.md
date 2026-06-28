# Variables and Outputs

## Input Variables

Input variables make Terraform configurations reusable and flexible. They are like function parameters — the configuration defines what it needs, and values are supplied at run time.

### Variable Types

**Primitive types:**
- `string` — text value
- `number` — numeric value (int or float)
- `bool` — true or false

**Complex types:**
- `list(string)` — ordered list of strings
- `set(string)` — unordered set (no duplicates)
- `map(string)` — key-value pairs (string values)
- `object({...})` — structured object with named attributes
- `tuple([...])` — fixed-length sequence of typed values

### Supplying Variable Values

Variables can be set in multiple ways (in order of precedence, highest last):

1. Default value in `variable` block
2. Environment variable (`TF_VAR_<name>`)
3. `.tfvars` file (`terraform.tfvars` or `*.auto.tfvars` loaded automatically)
4. `-var-file=<file>` flag
5. `-var="name=value"` flag (highest precedence)

## Output Values

Output values expose information from your configuration for:
- Display after `terraform apply`
- Use by other Terraform configurations (remote state)
- Use in scripts via `terraform output -json`

## In This Exercise

You will practice all variable types and output patterns using the `hashicorp/local` provider.

> **Exam objectives covered:** 4c, 4d
