# Terraform Samples for CockroachDB Cloud

This repository contains standalone Terraform root modules for creating
CockroachDB Cloud Advanced clusters on AWS. Each folder can be initialized and
applied independently.

## Deployments

| Folder | Regions | Default cluster name | Description |
| --- | --- | --- | --- |
| `cockroachcloud-london` | `eu-west-2` - London | `mn-london` | Single-region London cluster. |
| `cockroachcloud-london-canada` | `eu-west-2` - London, `ca-west-1` - Canada West | `mn-canada-london` | Two-region cluster spanning London and Canada West. |
| `cockroachcloud-london-canada-heterogeneous` | `eu-west-2` - London, `ca-west-1` - Canada West | `mn-london-canada-heterogeneous` | Two-region cluster with 8 vCPUs per London node and 4 vCPUs per Canada West node. |
| `cockroachcloud-london-canada-3region` | `eu-west-2` - London, `ca-west-1` - Canada West, `ca-central-1` - Canada Central | `mn-london-canada-3region` | Three-region cluster spanning London, Canada West, and Canada Central. |

All samples default to:

- 3 nodes per region
- 15 GiB storage per node
- `delete_protection = true`

Most samples default to 8 vCPUs per node. The heterogeneous sample uses 8 vCPUs
per London node and 4 vCPUs per Canada West node.

## Usage

Install Terraform, then choose one deployment folder and run:

```sh
cd cockroachcloud-london
export COCKROACH_API_KEY="<your-api-key>"
terraform init
terraform plan
terraform apply
```

Replace `cockroachcloud-london` with the folder for the deployment you want.
Each folder includes its own `README.md` and `terraform.tfvars.example`.

Terraform state files, local `.terraform/` directories, and real `.tfvars`
files are intentionally ignored. Provider lock files are committed so provider
versions are reproducible.
