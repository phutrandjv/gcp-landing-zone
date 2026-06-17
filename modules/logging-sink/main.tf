# Aggregated log sink cấp org -> GCS bucket tập trung (log archive).
# WAF: Operational Excellence + Security (audit trail tập trung, bất biến).
resource "google_logging_organization_sink" "this" {
  name             = var.name
  org_id           = var.org_id
  destination      = "storage.googleapis.com/${var.destination_bucket}"
  filter           = var.filter
  include_children = var.include_children
}

# Cấp quyền cho writer identity của sink ghi vào bucket.
resource "google_storage_bucket_iam_member" "sink_writer" {
  bucket = var.destination_bucket
  role   = "roles/storage.objectCreator"
  member = google_logging_organization_sink.this.writer_identity
}
