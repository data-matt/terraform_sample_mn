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
      name             = var.uk_region
      node_count       = var.uk_node_count
      num_virtual_cpus = var.uk_num_virtual_cpus
    },
    {
      name             = var.canada_region
      node_count       = var.canada_node_count
      num_virtual_cpus = var.canada_num_virtual_cpus
    },
    {
      name             = var.ireland_region
      node_count       = var.ireland_node_count
      num_virtual_cpus = var.ireland_num_virtual_cpus
    },
  ]

}

resource "cockroach_cluster" "phase_2" {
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
