# =========================================================================
# STAGE 01 - FOUNDATION
# Org policies, cây folder, log sink tập trung, IAM cấp org, budget.
# Backend: GCS (state bucket từ stage 00). Chạy: make plan / make apply.
# =========================================================================

# 1) Cây folder
module "folders" {
  source              = "../../modules/folder-hierarchy"
  parent              = "organizations/${var.org_id}"
  top_level_folders   = var.top_level_folders
  environment_folders = var.environment_folders
}

# 2) Org policies (Security Foundations)
module "org_policies" {
  source                        = "../../modules/org-policies"
  parent                        = "organizations/${var.org_id}"
  allowed_policy_member_domains = var.allowed_policy_member_domains
  allowed_resource_locations    = var.allowed_resource_locations
}

# 3) Logging project (dưới folder common) + bucket log archive
module "logging_project" {
  source          = "../../modules/project-factory"
  name            = "${var.prefix}-logging"
  project_id      = "${var.prefix}-logging-${var.project_suffix}"
  billing_account = var.billing_account
  folder_id       = module.folders.top_level_folder_ids["common"]
  activate_apis   = ["logging.googleapis.com", "storage.googleapis.com"]
  labels          = var.labels
}

resource "google_storage_bucket" "log_archive" {
  project                     = module.logging_project.project_id
  name                        = "${var.prefix}-org-logs-${var.project_suffix}"
  location                    = var.log_bucket_location
  uniform_bucket_level_access = true
  public_access_prevention    = "enforced"

  versioning {
    enabled = true
  }

  retention_policy {
    retention_period = var.log_retention_seconds
  }

  labels = var.labels
}

# 4) Aggregated org log sink -> bucket archive
module "log_sink" {
  source             = "../../modules/logging-sink"
  org_id             = var.org_id
  destination_bucket = google_storage_bucket.log_archive.name
}

# 5) IAM cấp org theo group
module "org_iam" {
  source   = "../../modules/iam-bindings"
  org_id   = var.org_id
  bindings = var.org_iam_bindings
}

# 6) Budget cảnh báo chi phí
module "budget" {
  count           = var.enable_budget ? 1 : 0
  source          = "../../modules/billing-budget"
  billing_account = var.billing_account
  display_name    = "${var.prefix}-org-monthly-budget"
  amount_units    = var.budget_amount_units
  currency_code   = var.budget_currency
}
