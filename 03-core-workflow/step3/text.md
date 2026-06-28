# Step 3 — Plan and Save an Execution Plan

## Task

Generate an execution plan and save it to a file for deterministic application.

```bash
cd /root/tf-workflow

# Generate plan and display it
terraform plan

# Generate plan and SAVE it to a file
terraform plan -out=tfplan
```

### Reading the plan output

The plan output uses symbols to show what will happen:

| Symbol | Action |
|--------|--------|
| `+` | Create resource |
| `-` | Destroy resource |
| `~` | Update resource in-place |
| `-/+` | Destroy and recreate |
| `<=` | Read data source |

### Why save the plan?

When you run `terraform apply tfplan` (using a saved plan):
- Terraform applies **exactly** what was reviewed — no surprises
- Nobody can add resources between the plan review and the apply
- This is the standard practice in CI/CD pipelines and team environments

### Inspect the saved plan

```bash
# View the saved plan in human-readable form
terraform show tfplan

# View plan in JSON format for automation
terraform show -json tfplan | python3 -m json.tool | head -50
```

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-workflow
terraform plan
terraform plan -out=tfplan
terraform show tfplan
```

</p>
</details>
