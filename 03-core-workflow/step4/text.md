# Step 4 — Apply and Format Configuration

## Task Part A: Apply using the saved plan

```bash
cd /root/tf-workflow
terraform apply tfplan

# Verify the file was created
cat /tmp/greeting.txt
terraform state list
```

## Task Part B: Format configuration with `terraform fmt`

Introduce a poorly formatted Terraform file and then fix it:

```bash
# Create a badly-formatted config file
cat > /root/tf-workflow/unformatted.tf << 'EOF'
variable   "env" {
    default =   "production"
        description = "The environment name"
}

output "env_name" {
    value =    var.env
}
EOF

# Check if it needs formatting (exits 1 if files need changes)
terraform fmt -check unformatted.tf
echo "Exit code: $?"

# Show the diff
terraform fmt -diff unformatted.tf

# Apply the formatting
terraform fmt unformatted.tf
cat unformatted.tf

# Now check passes
terraform fmt -check unformatted.tf
echo "Exit code: $?"
```

### `terraform fmt` flags

| Flag | Purpose |
|------|---------|
| `-check` | Exit 1 if files need formatting (for CI) |
| `-diff` | Show what would change |
| `-recursive` | Format all files in subdirectories |
| `-write=false` | Show changes without writing |

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-workflow

# Apply using saved plan
terraform apply tfplan
cat /tmp/greeting.txt

# Create badly formatted file
cat > unformatted.tf << 'EOF'
variable   "env" {
    default =   "production"
        description = "The environment name"
}

output "env_name" {
    value =    var.env
}
EOF

terraform fmt -check unformatted.tf   # exits 1
terraform fmt -diff unformatted.tf    # shows diff
terraform fmt unformatted.tf          # fixes formatting
terraform fmt -check unformatted.tf   # now exits 0
```

</p>
</details>
