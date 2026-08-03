output "cluster_id" {
  description = "CockroachDB Cloud cluster ID."
  value       = cockroach_cluster.london_canada_heterogeneous.id
}

output "cluster_regions" {
  description = "Configured cluster regions."
  value = [
    for region in cockroach_cluster.london_canada_heterogeneous.regions : {
      name             = region.name
      node_count       = region.node_count
      num_virtual_cpus = region.num_virtual_cpus
      sql_dns          = region.sql_dns
      ui_dns           = region.ui_dns
    }
  ]
}
