output "top_level_folders" {
  description = "Folder cấp 1 (tên -> folders/NNN)."
  value       = module.folders.top_level_folder_names
}

output "environment_folders" {
  description = "Folder môi trường (tên -> folders/NNN)."
  value       = module.folders.environment_folder_names
}

output "logging_project_id" {
  description = "Project chứa log archive."
  value       = module.logging_project.project_id
}

output "log_archive_bucket" {
  description = "Bucket lưu log tập trung."
  value       = google_storage_bucket.log_archive.name
}
