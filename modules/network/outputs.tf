output "network_id" {
  description = "ID của VPC."
  value       = google_compute_network.vpc.id
}

output "subnet_ids" {
  description = "Map subnet name -> id."
  value       = { for k, s in google_compute_subnetwork.subnets : k => s.id }
}
