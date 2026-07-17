variable "cluster_name" {
  description = "Name of the CockroachDB Cloud cluster."
  type        = string
  default     = "mn-london-canada-3region"

  validation {
    condition     = length(var.cluster_name) > 0
    error_message = "cluster_name must not be empty."
  }
}

variable "nodes_per_region" {
  description = "Number of CockroachDB nodes to provision in each AWS region."
  type        = number
  default     = 3

  validation {
    condition     = var.nodes_per_region >= 1
    error_message = "nodes_per_region must be at least 1."
  }
}

variable "num_virtual_cpus" {
  description = "Number of virtual CPUs per node."
  type        = number
  default     = 8

  validation {
    condition     = var.num_virtual_cpus >= 4
    error_message = "num_virtual_cpus must be at least 4."
  }
}

variable "storage_gib" {
  description = "Storage per node in GiB."
  type        = number
  default     = 15

  validation {
    condition     = var.storage_gib >= 15
    error_message = "storage_gib must be at least 15."
  }
}

variable "delete_protection" {
  description = "Whether to prevent accidental deletion of the cluster."
  type        = bool
  default     = true
}

variable "labels" {
  description = "Labels to attach to the CockroachDB Cloud cluster."
  type        = map(string)
  default = {
    environment = "development"
    managed-by  = "terraform"
  }
}
