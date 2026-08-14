variable "cluster_name" {
  description = "Name of the CockroachDB Cloud cluster."
  type        = string
  default     = "mn-phase-2-canada-uk-ireland"

  validation {
    condition     = length(var.cluster_name) > 0
    error_message = "cluster_name must not be empty."
  }
}

variable "uk_region" {
  description = "AWS region for the UK nodes."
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
  default     = 6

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

variable "canada_region" {
  description = "AWS region for the Canada nodes."
  type        = string
  default     = "ca-west-1"

  validation {
    condition     = length(var.canada_region) > 0
    error_message = "canada_region must not be empty."
  }
}

variable "canada_node_count" {
  description = "Number of CockroachDB nodes to provision in Canada."
  type        = number
  default     = 3

  validation {
    condition     = var.canada_node_count >= 1
    error_message = "canada_node_count must be at least 1."
  }
}

variable "canada_num_virtual_cpus" {
  description = "Number of virtual CPUs per Canada node."
  type        = number
  default     = 8

  validation {
    condition     = var.canada_num_virtual_cpus >= 4
    error_message = "canada_num_virtual_cpus must be at least 4."
  }
}

variable "ireland_region" {
  description = "AWS region for the Ireland nodes."
  type        = string
  default     = "eu-west-1"

  validation {
    condition     = length(var.ireland_region) > 0
    error_message = "ireland_region must not be empty."
  }
}

variable "ireland_node_count" {
  description = "Number of CockroachDB nodes to provision in Ireland."
  type        = number
  default     = 3

  validation {
    condition     = var.ireland_node_count >= 1
    error_message = "ireland_node_count must be at least 1."
  }
}

variable "ireland_num_virtual_cpus" {
  description = "Number of virtual CPUs per Ireland node."
  type        = number
  default     = 4

  validation {
    condition     = var.ireland_num_virtual_cpus >= 4
    error_message = "ireland_num_virtual_cpus must be at least 4."
  }
}

variable "storage_gib" {
  description = "Storage per node in GiB. The default, 512 GiB, represents the requested 0.5 TB class."
  type        = number
  default     = 512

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
    phase       = "phase-2"
  }
}
