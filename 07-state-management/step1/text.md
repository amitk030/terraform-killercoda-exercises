# Step 1 — Understand the State File

The environment is being prepared in the background with a Terraform configuration already applied.

## Task

Explore the state file structure to understand how Terraform tracks resources.

```bash
cd /root/tf-state

# Wait for background setup if needed
while [ ! -f /tmp/terraform_ready ]; do sleep 2; done
echo "Ready!"
```

### Examine the state file

```bash
# View the full state file (JSON)
cat terraform.tfstate

# Pretty-print it
cat terraform.tfstate | python3 -m json.tool
```

### State file anatomy

The state file contains:

```json
{
  "version": 4,
  "terraform_version": "x.x.x",
  "serial": 1,            ← increments with each change
  "lineage": "...",       ← unique ID for this state
  "outputs": { ... },
  "resources": [
    {
      "mode": "managed",  ← "managed" or "data"
      "type": "local_file",
      "name": "alpha",
      "instances": [
        {
          "attributes": {
            "filename": "/tmp/state-alpha.txt",
            "content": "...",
            ...
          }
        }
      ]
    }
  ]
}
```

### Key questions to answer

```bash
# How many resources are tracked?
cat terraform.tfstate | python3 -c "import sys,json; s=json.load(sys.stdin); print(f'Resources: {len(s[\"resources\"])}')"

# What is the serial number?
cat terraform.tfstate | python3 -c "import sys,json; s=json.load(sys.stdin); print(f'Serial: {s[\"serial\"]}')"

# Apply again — the serial should increment even if nothing changes
terraform apply -auto-approve
cat terraform.tfstate | python3 -c "import sys,json; s=json.load(sys.stdin); print(f'New serial: {s[\"serial\"]}')"
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-state
while [ ! -f /tmp/terraform_ready ]; do sleep 2; done

cat terraform.tfstate | python3 -m json.tool | head -40

cat terraform.tfstate | python3 -c "
import sys, json
s = json.load(sys.stdin)
print(f'Resources: {len(s[\"resources\"])}')
print(f'Serial: {s[\"serial\"]}')
"
```

</p>
</details>
