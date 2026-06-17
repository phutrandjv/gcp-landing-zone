output "host_project_id" {
  description = "Host project của Shared VPC."
  value       = module.host_project.project_id
}

output "network_id" {
  description = "ID Shared VPC."
  value       = module.shared_vpc.network_id
}
