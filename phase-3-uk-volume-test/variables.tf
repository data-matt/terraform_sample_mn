variable "cluster_name" {
  description = "Name of the CockroachDB Cloud cluster."
  type        = string
  default     = "mn-phase-3-uk-volume-test"

  validation {
    condition     = length(var.cluster_name) > 0
    error_message = "cluster_name must not be empty."
  }
}

variable "uk_region" {
  description = "AWS region for the UK volume-test cluster."
  type        = string
  default     = "eu-west-2"

  validation {
    condition     = length(var.uk_region) > 0
    error_message = "uk_region must not be empty."
  }
}

variable "uk_node_count" {
  description = "Number of CockroachDB nodes to provision in the UK region."
  type        = number
  default     = 12

  validation {
    condition     = var.uk_node_count >= 1
    error_message = "uk_node_count must be at least 1."
  }
}

variable "uk_num_virtual_cpus" {
  description = "Number of virtual CPUs per UK node."
  type        = number
  default     = 8

  validation {
    condition     = var.uk_num_virtual_cpus >= 4
    error_message = "uk_num_virtual_cpus must be at least 4."
  }
}

variable "storage_gib" {
  description = "Storage per node in GiB. The default, 2458 GiB, represents the requested 2.4 TB class."
  type        = number
  default     = 2458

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
    environment = "uat"
    managed-by  = "terraform"
    phase       = "phase-3"
  }
}
