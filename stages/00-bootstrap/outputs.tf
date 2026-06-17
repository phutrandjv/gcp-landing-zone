output "seed_project_id" {
  description = "Seed/admin project ID."
  value       = module.seed_project.project_id
}

output "state_bucket" {
  description = "Tên GCS bucket lưu Terraform state — dùng để cấu hình backend các stage."
  value       = module.state_backend.bucket_name
}

output "terraform_sa_email" {
  description = "Email Terraform Admin SA — impersonate SA này khi chạy các stage."
  value       = google_service_account.terraform.email
}
