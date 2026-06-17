output "bucket_name" {
  description = "Tên bucket lưu state."
  value       = google_storage_bucket.state.name
}

output "bucket_url" {
  description = "URL gs:// của bucket."
  value       = google_storage_bucket.state.url
}
