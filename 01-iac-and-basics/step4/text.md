# Step 4 — Apply the Configuration

## Task

Apply the Terraform configuration to create the file:

```bash
cd /root/tf-basics
terraform apply -auto-approve
```

### Verify the result

After apply, Terraform has:
1. Created `/tmp/hello.txt` with the specified content
2. Written a `terraform.tfstate` file recording what it created

Verify both:

```bash
# The file Terraform created
cat /tmp/hello.txt

# The state file that tracks what Terraform manages
cat terraform.tfstate
```

### Update the configuration

Now change the content of the file and apply again to see IaC in action:

```bash
# Edit main.tf: change the content value to something else
sed -i 's/Hello, Terraform!.*/Updated content via IaC./' /root/tf-basics/main.tf

# Apply again — Terraform detects the drift and updates the file
terraform apply -auto-approve

cat /tmp/hello.txt
```

Notice: Terraform only changed what was different — the file content. This is **idempotent** behaviour: applying the same config multiple times produces the same result.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-basics

# Apply
terraform apply -auto-approve

# Verify
cat /tmp/hello.txt
cat terraform.tfstate

# Update and re-apply
sed -i 's/Infrastructure as Code works./Updated content via IaC./' main.tf
terraform apply -auto-approve
cat /tmp/hello.txt
```

</p>
</details>
