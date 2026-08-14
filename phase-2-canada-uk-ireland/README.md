# Phase 2 - Canada UK Ireland

This Terraform root module creates the Phase 2 CockroachDB Cloud Advanced
cluster on AWS across Canada, the UK, and Ireland.

Default topology:

- `eu-west-2` - UK / London: 6 nodes, 8 vCPUs per node
- `ca-west-1` - Canada: 3 nodes, 8 vCPUs per node
- `eu-west-1` - Ireland: 3 nodes, 4 vCPUs per node
- 512 GiB storage per node, representing the requested 0.5 TB class

This uses per-region vCPU sizing. CockroachDB's Terraform provider supports
that for heterogeneous Advanced clusters, but it requires the relevant
organization feature flag.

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
