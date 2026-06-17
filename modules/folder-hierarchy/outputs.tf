output "top_level_folder_ids" {
  description = "Map tên -> folder id (folders/NNN) cho folder cấp 1."
  value       = { for k, f in google_folder.top : k => f.folder_id }
}

output "top_level_folder_names" {
  description = "Map tên -> resource name (folders/NNN)."
  value       = { for k, f in google_folder.top : k => f.name }
}

output "environment_folder_ids" {
  description = "Map tên -> folder id cho folder môi trường."
  value       = { for k, f in google_folder.env : k => f.folder_id }
}

output "environment_folder_names" {
  description = "Map tên -> resource name cho folder môi trường."
  value       = { for k, f in google_folder.env : k => f.name }
}
