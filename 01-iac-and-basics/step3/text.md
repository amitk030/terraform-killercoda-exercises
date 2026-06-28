# Step 3 — Generate an Execution Plan

## Task

Run `terraform plan` to preview what Terraform will do — without making any changes.

```bash
cd /root/tf-basics
terraform plan
```

### Reading the plan output

The plan output shows:
- **`+` (green)** — resources that will be **created**
- **`~` (yellow)** — resources that will be **updated in place**
- **`-` (red)** — resources that will be **destroyed**
- **`-/+` (red/green)** — resources that will be **destroyed and recreated**

You should see something like:

```
Terraform will perform the following actions:

  # local_file.hello will be created
  + resource "local_file" "hello" {
      + content              = "Hello, Terraform! Infrastructure as Code works."
      + filename             = "/tmp/hello.txt"
      ...
    }

Plan: 1 to add, 0 to change, 0 to destroy.
```

### Why is planning important?

The plan step lets you **review changes before applying** them. In production, team members review the plan output in a pull request before approving an apply. This is a core IaC safety mechanism.

<details><summary>Solution</summary>
<p>

```bash
cd /root/tf-basics
terraform plan
```

</p>
</details>
