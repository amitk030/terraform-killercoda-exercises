# Well Done!

You have completed the **Resources and Data Sources** exercise.

## Key Takeaways

- `resource` blocks define infrastructure Terraform **creates and manages**
- `data` blocks read **existing** infrastructure without creating anything
- Reference a resource attribute as `<type>.<name>.<attribute>` (e.g., `random_string.id.result`)
- Implicit dependencies are created automatically when you reference another resource's attributes
- Use `depends_on` only for dependencies not captured by attribute references
- `terraform graph` visualizes the dependency graph

## Resource vs Data Source

| | `resource` | `data` |
|--|-----------|--------|
| Creates infrastructure | Yes | No |
| Appears in state | Yes | Cached in state |
| Address prefix | `<type>.<name>` | `data.<type>.<name>` |
| Managed by Terraform | Yes | Read-only |

## References

- [Resources](https://developer.hashicorp.com/terraform/language/resources)
- [Data Sources](https://developer.hashicorp.com/terraform/language/data-sources)
- [Resource Dependencies](https://developer.hashicorp.com/terraform/tutorials/configuration-language/dependencies)
- [References to Named Values](https://developer.hashicorp.com/terraform/language/expressions/references)
