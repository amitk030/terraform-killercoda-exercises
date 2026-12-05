# Step 2 — Validate Configuration

## Task

Practice using `terraform validate` by first introducing a syntax error, then fixing it.

### Step 2a: Introduce an error

Back up the file, then append a broken resource block:

```bash
cd /root/tf-workflow

# Back up the good config first
cp main.tf main.tf.bak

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
Error: Unclosed configuration block
```

### Step 2b: Fix the error and validate again

Restore from backup:

```bash
# Restore the original valid config
cp main.tf.bak main.tf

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

# Back up first
cp main.tf main.tf.bak

# Introduce the error
cat >> main.tf << 'EOF'

resource "local_file" "broken" {
  filename = "/tmp/broken.txt"
  content  = "this block is incomplete"
EOF

# See the error
terraform validate

# Restore from backup
cp main.tf.bak main.tf

# Confirm it's valid
terraform validate
terraform validate -json
```

</p>
</details>
