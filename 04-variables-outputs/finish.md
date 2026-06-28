# Well Done!

You have completed the **Variables and Outputs** exercise.

## Key Takeaways

- Use `variable` blocks to parameterize configurations — avoid hardcoding values
- Primitive types: `string`, `number`, `bool`
- Complex types: `list()`, `set()`, `map()`, `object()`, `tuple()`
- Supply values via `-var`, `-var-file`, `.tfvars`, or `TF_VAR_` environment variables
- Use `validation` blocks to enforce constraints on variable values
- `output` blocks expose values after apply — access them with `terraform output`
- Mark outputs `sensitive = true` to prevent them from appearing in CLI output

## Variable Precedence (lowest to highest)

1. Default in `variable {}` block
2. `TF_VAR_name` environment variable
3. `terraform.tfvars` / `*.auto.tfvars`
4. `-var-file=<file>` flag
5. `-var="name=value"` flag

## Output CLI Commands

```bash
terraform output                    # show all outputs
terraform output <name>             # show specific output
terraform output -json              # JSON format (for scripting)
terraform output -raw <name>        # raw string value (no quotes)
```

## References

- [Input Variables](https://developer.hashicorp.com/terraform/language/values/variables)
- [Output Values](https://developer.hashicorp.com/terraform/language/values/outputs)
- [Type Constraints](https://developer.hashicorp.com/terraform/language/expressions/type-constraints)
