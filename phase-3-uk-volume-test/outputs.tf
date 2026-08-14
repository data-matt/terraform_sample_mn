output "cluster_id" {
  description = "CockroachDB Cloud cluster ID."
  value       = cockroach_cluster.phase_3.id
}

output "cluster_regions" {
  description = "Configured cluster regions and generated endpoints."
  value = [
    for region in cockroach_cluster.phase_3.regions : {
      name       = region.name
      node_count = region.node_count
      sql_dns    = region.sql_dns
      ui_dns     = region.ui_dns
    }
  ]
}

output "cluster_sizing" {
  description = "Requested phase sizing."
  value = {
    storage_gib = var.storage_gib
    regions     = local.regions
    vcpus       = var.uk_num_virtual_cpus
  }
}
