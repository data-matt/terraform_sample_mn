# CockroachDB Cloud AWS Canada/London Cluster

This Terraform root module creates a CockroachDB Cloud Advanced cluster on AWS
in two regions:

- `ca-central-1` - Canada Central
- `eu-west-2` - London

The cluster defaults to 3 nodes per region, 4 vCPUs per node, and 15 GiB of
storage per node.

## Prerequisites

Install the Terraform CLI on the machine where you will run `terraform init`,
`terraform plan`, and `terraform apply`.

On macOS with Homebrew:

```sh
brew tap hashicorp/tap
brew install hashicorp/tap/terraform
terraform version
```

For Linux, Windows, or manual installation, use HashiCorp's official install
instructions: <https://developer.hashicorp.com/terraform/install>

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
