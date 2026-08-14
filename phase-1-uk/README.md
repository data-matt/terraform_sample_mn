# Phase 1 - UK

This Terraform root module creates the Phase 1 CockroachDB Cloud Advanced
cluster on AWS for the UK phase.

Default topology:

- `eu-west-2` - UK / London
- 6 nodes
- 8 vCPUs per node
- 512 GiB storage per node, representing the requested 0.5 TB class

## Usage

Export a CockroachDB Cloud API key before running Terraform:

```sh
export COCKROACH_API_KEY="<your-api-key>"
```

Create a local variable file if you want to override the defaults:

```sh
cp terraform.tfvars.example terraform.tfvars
```

Then initialize and apply from this directory:

```sh
terraform init
terraform plan
terraform apply
```

Set `delete_protection = false` before destroying the cluster.
