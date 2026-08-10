# terraform

Terraform module examples for provisioning AWS infrastructure, structured as reusable modules composed by an environment.

## Layout

```
modules/
  vpc/          # VPC, public subnets, internet gateway, routing
  s3-bucket/    # S3 bucket with versioning, SSE-S3 encryption, and public access blocked
environments/
  dev/          # Wires the modules together for the dev environment
```

## Usage

```bash
cd environments/dev
terraform init
terraform plan
```

Configure a remote state backend (commented out in `environments/dev/main.tf`) before using this for anything beyond local experimentation.

## CI

On every push/PR, `terraform fmt`, `terraform validate` (no credentials needed — `init -backend=false`), and a [Checkov](https://github.com/bridgecrewio/checkov) static security scan run against the modules. There's no `plan`/`apply` in CI since that requires real cloud credentials — this pipeline only gates on the code itself.
