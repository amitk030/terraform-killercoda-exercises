# Functions and Expressions

## Built-in Functions

Terraform includes many built-in functions you can use in expressions. They are called with the syntax `function_name(arg1, arg2, ...)`.

### Categories

**String functions:**
- `format(format, ...)` — formatted string
- `upper(s)` / `lower(s)` — change case
- `trimspace(s)` — remove leading/trailing whitespace
- `replace(s, old, new)` — string replacement
- `split(sep, s)` — split into list
- `join(sep, list)` — join list into string
- `substr(s, offset, length)` — substring
- `length(s)` — string length

**Collection functions:**
- `length(list)` — number of elements
- `toset(list)` — convert list to set (removes duplicates)
- `tolist(set)` — convert set to list
- `flatten(list_of_lists)` — flatten nested lists
- `merge(map1, map2)` — merge maps
- `keys(map)` / `values(map)` — extract keys or values
- `contains(list, value)` — check membership
- `concat(list1, list2)` — join lists

**Encoding / hashing:**
- `jsonencode(value)` — encode to JSON
- `jsondecode(str)` — parse JSON
- `base64encode(s)` / `base64decode(s)` — base64
- `sha256(s)` — SHA-256 hash

**File:**
- `file(path)` — read file contents
- `templatefile(path, vars)` — render a template file

## Expressions

- **`for` expression:** `[for item in list : transform(item)]`
- **Conditional:** `condition ? true_val : false_val`
- **String interpolation:** `"Hello, ${var.name}!"`
- **Heredoc:** `<<-EOT ... EOT`

> **Exam objective covered:** 4e
