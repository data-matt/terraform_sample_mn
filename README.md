# Terraform Samples for CockroachDB Cloud

This repository contains standalone Terraform root modules for the CockroachDB
Cloud Advanced AWS test phases. Each phase folder can be initialized and applied
independently.

## Phase Deployments

| Folder | Regions | Default cluster name | Default sizing |
| --- | --- | --- | --- |
| `phase-1-uk` | `eu-west-2` - UK / London | `mn-phase-1-uk` | 6 UK nodes, 8 vCPUs per node, 512 GiB per node. |
| `phase-2-canada-uk-ireland` | `eu-west-2` - UK / London, `ca-west-1` - Canada, `eu-west-1` - Ireland | `mn-phase-2-canada-uk-ireland` | UK: 6 nodes @ 8 vCPUs. Canada: 3 nodes @ 8 vCPUs. Ireland: 3 nodes @ 4 vCPUs. 512 GiB per node. |
| `phase-3-uk-volume-test` | `eu-west-2` - UK / London | `mn-phase-3-uk-volume-test` | 12 UK nodes, 8 vCPUs per node, 2458 GiB per node. |

The Terraform provider uses `storage_gib`, so the requested storage classes are
represented as:

- 0.5 TB: `512` GiB
- 2.4 TB: `2458` GiB

All phase samples default to `delete_protection = true`.

Phase 3 defaults to the fresh UK volume-test cluster option. If you are reusing
or importing Phase 2 state, the Phase 3 module defines the UK-only cluster
infrastructure shape.

## Usage

Install Terraform, then choose one deployment folder and run:

```sh
cd phase-1-uk
export COCKROACH_API_KEY="<your-api-key>"
terraform init
terraform plan
terraform apply
```

Replace `phase-1-uk` with the phase folder you want. Each folder
includes its own `README.md` and `terraform.tfvars.example`.

Terraform state files, local `.terraform/` directories, and real `.tfvars`
files are intentionally ignored. Provider lock files are committed so provider
versions are reproducible.
