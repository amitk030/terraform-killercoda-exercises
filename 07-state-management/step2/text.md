# Step 2 — Inspect State with the CLI

## Task

Use `terraform state` subcommands to inspect and navigate state without editing files.

```bash
cd /root/tf-state
```

### List all resources

```bash
terraform state list
```

You should see something like:
```
local_file.alpha
local_file.beta
local_file.gamma
random_string.id
```

### Show a specific resource

```bash
# Show all attributes of a resource
terraform state show local_file.alpha
terraform state show random_string.id

# Show in JSON format (for automation)
terraform show -json | python3 -m json.tool | grep -A 20 '"local_file.alpha"'
```

### Pull state as JSON

```bash
# Pull is useful for piping state to other tools
terraform state pull | python3 -m json.tool | head -60

# Save a backup of state before making changes
terraform state pull > /tmp/state-backup.json
echo "Backup saved with $(wc -c < /tmp/state-backup.json) bytes"
```

### Useful inspection patterns

```bash
# Count resources by type
terraform state list | cut -d'.' -f1 | sort | uniq -c

# Find all resources of a specific type
terraform state list | grep "^local_file\."

# Check if a specific resource exists
terraform state list | grep -q "local_file.alpha" && echo "exists" || echo "not found"
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-state

# List all resources
terraform state list

# Show specific resources
terraform state show local_file.alpha
terraform state show random_string.id

# Pull and backup state
terraform state pull > /tmp/state-backup.json
echo "Backup: $(wc -c < /tmp/state-backup.json) bytes"

# Count by type
terraform state list | cut -d'.' -f1 | sort | uniq -c
```

</p>
</details>
