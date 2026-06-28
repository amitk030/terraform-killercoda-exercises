# Resources and Data Sources

## Resource Blocks

A `resource` block describes a piece of infrastructure you want Terraform to **create and manage**.

```hcl
resource "<PROVIDER>_<TYPE>" "<LOCAL_NAME>" {
  # configuration arguments
}
```

- **`<PROVIDER>_<TYPE>`** — identifies what kind of resource (e.g., `local_file`, `random_string`)
- **`<LOCAL_NAME>`** — a name you choose for use within the configuration
- Together they form the **resource address**: `local_file.example`

### Meta-Arguments

Resource blocks support special meta-arguments:

| Meta-argument | Purpose |
|---------------|---------|
| `count` | Create multiple instances of a resource |
| `for_each` | Create instances from a map or set |
| `depends_on` | Explicit dependency declaration |
| `lifecycle` | Control create/update/destroy behaviour |
| `provider` | Override which provider instance to use |

## Data Source Blocks

A `data` block reads **existing** infrastructure — it does not create anything.

```hcl
data "<PROVIDER>_<TYPE>" "<LOCAL_NAME>" {
  # filter/query arguments
}
```

Reference it as `data.<TYPE>.<LOCAL_NAME>.<attribute>`.

## Dependencies

Terraform automatically determines order based on **implicit dependencies** — when you reference one resource's attribute in another resource's argument, Terraform knows it must create the first one first.

Use **`depends_on`** only when the dependency is not reflected in attribute references (e.g., side effects via a `null_resource`).

## In This Exercise

You will create resources, reference attributes between them, define dependencies, and read existing files with data sources.

> **Exam objectives covered:** 4a, 4b, 4f
