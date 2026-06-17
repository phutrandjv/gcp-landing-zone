output "writer_identity" {
  description = "Service account identity mà sink dùng để ghi log."
  value       = google_logging_organization_sink.this.writer_identity
}

output "sink_name" {
  description = "Tên sink."
  value       = google_logging_organization_sink.this.name
}
