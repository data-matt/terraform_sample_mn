terraform {
  required_version = ">= 1.5.0"

  required_providers {
    cockroach = {
      source  = "cockroachdb/cockroach"
      version = "~> 1.21"
    }
  }
}

provider "cockroach" {}

locals {
  regions = [
    {
      name             = "eu-west-2"
      node_count       = var.nodes_per_region
      num_virtual_cpus = var.uk_num_virtual_cpus
    },
    {
      name             = "ca-west-1"
      node_count       = var.nodes_per_region
      num_virtual_cpus = var.canada_num_virtual_cpus
    },
  ]
}

resource "cockroach_cluster" "london_canada_heterogeneous" {
  name           = var.cluster_name
  cloud_provider = "AWS"
  plan           = "ADVANCED"

  dedicated = {
    storage_gib = var.storage_gib
  }

  regions           = local.regions
  delete_protection = var.delete_protection
  labels            = var.labels
}
