# Step 4 — Verbose Logging with TF_LOG

## Task

Enable Terraform's verbose logging to debug issues and understand what Terraform does internally.

```bash
cd /root/tf-advanced
```

### Log Levels

| Level | What you see |
|-------|-------------|
| `ERROR` | Only errors |
| `WARN` | Errors and warnings |
| `INFO` | Normal operational messages |
| `DEBUG` | Detailed troubleshooting info including HTTP requests |
| `TRACE` | Very detailed — provider plugin communication |

### Part A: Enable logging to stderr

```bash
# Set INFO level — reasonable for general debugging
TF_LOG=INFO terraform plan 2>&1 | head -30

# Set DEBUG — shows provider API calls
TF_LOG=DEBUG terraform plan 2>&1 | head -50

# Log only Terraform core (not provider logs)
TF_LOG_CORE=DEBUG TF_LOG_PROVIDER=OFF terraform plan 2>&1 | head -30
```

### Part B: Write logs to a file

```bash
# Redirect logs to a file (much easier to analyze)
TF_LOG=DEBUG TF_LOG_PATH=/tmp/terraform-debug.log terraform plan

# View the log file
wc -l /tmp/terraform-debug.log
head -20 /tmp/terraform-debug.log
grep "DEBUG" /tmp/terraform-debug.log | head -10

# You can filter for specific patterns
grep -i "provider" /tmp/terraform-debug.log | head -10
grep -i "plugin" /tmp/terraform-debug.log | head -10
```

### Part C: Log a terraform apply

```bash
TF_LOG=INFO TF_LOG_PATH=/tmp/apply-info.log terraform apply -auto-approve

# Check the log
cat /tmp/apply-info.log
```

### When to use verbose logging

- Provider plugin not working as expected
- Investigating slow operations
- Debugging authentication issues (use carefully with sensitive credentials)
- Understanding Terraform's internal behavior for exam prep

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-advanced

# Log to file
TF_LOG=DEBUG TF_LOG_PATH=/tmp/terraform-debug.log terraform plan
wc -l /tmp/terraform-debug.log
head -20 /tmp/terraform-debug.log

# INFO level apply log
TF_LOG=INFO TF_LOG_PATH=/tmp/apply-info.log terraform apply -auto-approve
cat /tmp/apply-info.log
```

</p>
</details>
