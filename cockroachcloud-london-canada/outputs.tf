output "cluster_id" {
  description = "CockroachDB Cloud cluster ID."
  value       = cockroach_cluster.canada_london.id
}

output "cluster_regions" {
  description = "Configured cluster regions."
  value = [
    for region in cockroach_cluster.canada_london.regions : {
      name       = region.name
      node_count = region.node_count
      sql_dns    = region.sql_dns
      ui_dns     = region.ui_dns
    }
  ]
}
