# Step 2 — Validate Configuration

## Task

Practice using `terraform validate` by first introducing a syntax error, then fixing it.

### Step 2a: Introduce an error

Add a broken resource block to `main.tf`:

```bash
cd /root/tf-workflow

cat >> main.tf << 'EOF'

# Intentionally broken resource — missing closing brace
resource "local_file" "broken" {
  filename = "/tmp/broken.txt"
  content  = "this block is incomplete"
EOF
```

Now validate:

```bash
terraform validate
```

You should see an error like:
```
Error: Argument or block definition required
```

### Step 2b: Fix the error and validate again

Remove the broken block:

```bash
# Remove the last 6 lines we just added
head -n -6 main.tf > /tmp/main_fixed.tf && mv /tmp/main_fixed.tf main.tf

# Validate the fixed config
terraform validate

# Validate with JSON output (useful in CI)
terraform validate -json
```

A valid configuration returns:
```json
{"valid": true, "error_count": 0, "warning_count": 0, "diagnostics": []}
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-workflow

# Introduce the error
cat >> main.tf << 'EOF'

resource "local_file" "broken" {
  filename = "/tmp/broken.txt"
  content  = "this block is incomplete"
EOF

# See the error
terraform validate

# Fix it
head -n -5 main.tf > /tmp/main_fixed.tf && mv /tmp/main_fixed.tf main.tf

# Confirm it's valid
terraform validate
terraform validate -json
```

</p>
</details>
