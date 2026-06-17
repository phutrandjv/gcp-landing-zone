# =========================================================================
# STAGE 00 - BOOTSTRAP
# Tạo seed project, GCS state backend, Terraform Admin SA + quyền cấp org.
# Chạy 1 lần cho mỗi org mới. Xem README để migrate state sang GCS.
# =========================================================================

locals {
  seed_apis = [
    "cloudresourcemanager.googleapis.com",
    "cloudbilling.googleapis.com",
    "iam.googleapis.com",
    "serviceusage.googleapis.com",
    "orgpolicy.googleapis.com",
    "logging.googleapis.com",
    "storage.googleapis.com",
    "billingbudgets.googleapis.com",
  ]

  # Quyền cấp org tối thiểu để stage foundation chạy được.
  terraform_sa_org_roles = [
    "roles/resourcemanager.folderAdmin",
    "roles/resourcemanager.organizationViewer",
    "roles/resourcemanager.projectCreator",
    "roles/orgpolicy.policyAdmin",
    "roles/logging.configWriter",
  ]
}

module "seed_project" {
  source          = "../../modules/project-factory"
  name            = "${var.prefix}-seed"
  project_id      = "${var.prefix}-seed-${var.project_suffix}"
  billing_account = var.billing_account
  org_id          = var.org_id
  activate_apis   = local.seed_apis
  labels          = var.labels
}

module "state_backend" {
  source     = "../../modules/tf-state-backend"
  project_id = module.seed_project.project_id
  name       = "${var.prefix}-tf-state-${var.project_suffix}"
  location   = var.state_bucket_location
  labels     = var.labels
}

resource "google_service_account" "terraform" {
  project      = module.seed_project.project_id
  account_id   = "terraform-admin"
  display_name = "Terraform Admin SA (landing zone)"
}

resource "google_organization_iam_member" "terraform_sa" {
  for_each = toset(local.terraform_sa_org_roles)
  org_id   = var.org_id
  role     = each.value
  member   = "serviceAccount:${google_service_account.terraform.email}"
}

resource "google_billing_account_iam_member" "terraform_sa_billing" {
  billing_account_id = var.billing_account
  role               = "roles/billing.user"
  member             = "serviceAccount:${google_service_account.terraform.email}"
}

resource "google_service_account_iam_member" "impersonators" {
  for_each           = toset(var.terraform_sa_impersonators)
  service_account_id = google_service_account.terraform.name
  role               = "roles/iam.serviceAccountTokenCreator"
  member             = each.value
}
