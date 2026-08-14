# Phase 3 - UK Volume Test

This Terraform root module creates the Phase 3 CockroachDB Cloud Advanced
cluster on AWS for the UK volume test.

Default topology:

- `eu-west-2` - UK / London
- 12 nodes
- 8 vCPUs per node
- 2458 GiB storage per node, representing the requested 2.4 TB class
- No Canada or Ireland cluster regions

The defaults match the "spin up a new cluster for the UK volume test" option. If
you are instead reusing or importing the Phase 2 cluster state, this module's
UK-only `regions` block is the infrastructure change that removes the Canada and
Ireland cluster regions.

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
