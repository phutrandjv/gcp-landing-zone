variable "org_id" {
  description = "Organization ID (vd: 123456789012)."
  type        = string
}

variable "billing_account" {
  description = "Billing Account ID (vd: ABCDEF-123456-7890AB)."
  type        = string
}

variable "prefix" {
  description = "Tiền tố đặt tên tài nguyên (vd: example)."
  type        = string
  default     = "example"
}

variable "project_suffix" {
  description = "Hậu tố ngẫu nhiên để project_id/bucket duy nhất (vd: a1b2)."
  type        = string
}

variable "default_region" {
  description = "Region mặc định."
  type        = string
  default     = "asia-northeast1"
}

variable "state_bucket_location" {
  description = "Location của bucket state."
  type        = string
  default     = "ASIA"
}

variable "terraform_sa_impersonators" {
  description = "Danh sách member được phép impersonate Terraform SA (vd: group:gcp-org-admins@example.com)."
  type        = list(string)
  default     = []
}

variable "labels" {
  description = "Nhãn chung."
  type        = map(string)
  default = {
    managed-by = "terraform"
    component  = "landing-zone-bootstrap"
  }
}
