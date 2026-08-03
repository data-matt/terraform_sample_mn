output "cluster_id" {
  description = "CockroachDB Cloud cluster ID."
  value       = cockroach_cluster.london_canada_heterogeneous.id
}

output "cluster_regions" {
  description = "Configured cluster regions and generated endpoints."
  value = [
    for region in cockroach_cluster.london_canada_heterogeneous.regions : {
      name       = region.name
      node_count = region.node_count
      sql_dns    = region.sql_dns
      ui_dns     = region.ui_dns
    }
  ]
}

output "cluster_region_sizing" {
  description = "Configured node count and vCPU sizing by region."
  value       = local.regions
}
