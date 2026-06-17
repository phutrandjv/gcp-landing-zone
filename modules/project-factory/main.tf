# Tạo project chuẩn hóa: gắn billing, bật API, gắn nhãn, dọn default network.
# WAF: Operational Excellence (chuẩn hóa), Cost (labels), Security (no default net).
locals {
  use_folder = var.folder_id != null
}

resource "google_project" "this" {
  name                = var.name
  project_id          = var.project_id
  billing_account     = var.billing_account
  org_id              = local.use_folder ? null : var.org_id
  folder_id           = local.use_folder ? var.folder_id : null
  labels              = var.labels
  auto_create_network = false

  lifecycle {
    ignore_changes = [org_id, folder_id]
  }
}

resource "google_project_service" "apis" {
  for_each                    = toset(var.activate_apis)
  project                     = google_project.this.project_id
  service                     = each.value
  disable_dependent_services  = false
  disable_on_destroy          = false
}
