# Well Done!

You have completed the **Functions and Expressions** exercise.

## Key Takeaways

- Terraform has hundreds of built-in functions — no need to import libraries
- Use `terraform console` for interactive function testing
- `templatefile()` is the idiomatic way to generate complex file content
- The `for` expression works over lists, sets, and maps
- Conditional expressions (`condition ? a : b`) replace if/else logic

## Quick Function Reference

```hcl
# String
upper("hello")           # "HELLO"
format("%-10s", "hi")    # "hi        "
join(", ", ["a","b"])    # "a, b"
split(",", "a,b,c")      # ["a","b","c"]
replace("hello", "l","r") # "herro"

# Collection
length(["a","b","c"])    # 3
toset(["a","a","b"])     # {"a","b"}
merge({a=1},{b=2})       # {a=1,b=2}
flatten([[1,2],[3]])     # [1,2,3]
keys({a=1,b=2})          # ["a","b"]

# Encoding
jsonencode({a=1})        # "{\"a\":1}"
base64encode("hello")    # "aGVsbG8="

# For expression
[for s in ["a","b"] : upper(s)]     # ["A","B"]
{for k,v in {a=1} : k => v * 2}    # {a=2}
```

## Explore in Console

```bash
terraform console
> upper("terraform")
> join("-", ["dev", "us-east", "1"])
> length(toset(["a","a","b"]))
> jsondecode("{\"key\":\"value\"}")
```

## References

- [Built-in Functions](https://developer.hashicorp.com/terraform/language/functions)
- [Expressions](https://developer.hashicorp.com/terraform/language/expressions)
- [templatefile](https://developer.hashicorp.com/terraform/language/functions/templatefile)
