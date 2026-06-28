# Well Done!

You have completed the **Terraform Modules** exercise.

## Key Takeaways

- Modules are directories of `.tf` files — even your root configuration is a module
- Local modules use a relative path: `source = "./modules/name"`
- Variables in child modules are scoped to that module — always pass values explicitly
- Access child module outputs via `module.<module_name>.<output_name>`
- After adding a new module, run `terraform init` to download/register it
- Use `version` to pin registry modules to specific versions

## Module Block Anatomy

```hcl
module "example" {
  source  = "./modules/my-module"   # required
  version = "~> 1.0"               # for registry modules only

  # Pass values to module's input variables
  input_var_one = "value1"
  input_var_two = var.some_variable
}

# Access module outputs
output "result" {
  value = module.example.output_name
}
```

## Module State Addresses

Resources inside modules have a longer address in state:

```
module.example.local_file.config
module.example.random_string.id
```

## References

- [Modules Overview](https://developer.hashicorp.com/terraform/language/modules)
- [Module Composition](https://developer.hashicorp.com/terraform/language/modules/develop/composition)
- [Find and Use Modules](https://developer.hashicorp.com/terraform/registry/modules/use)
- [Build a Local Module Tutorial](https://developer.hashicorp.com/terraform/tutorials/modules/module-create)
