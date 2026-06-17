variable "org_id" {
  description = "Organization ID."
  type        = string
}

variable "billing_account" {
  description = "Billing Account ID."
  type        = string
}

variable "prefix" {
  description = "Tiền tố đặt tên."
  type        = string
  default     = "example"
}

variable "project_suffix" {
  description = "Hậu tố ngẫu nhiên cho project/bucket duy nhất."
  type        = string
}

variable "default_region" {
  description = "Region mặc định."
  type        = string
  default     = "asia-northeast1"
}

# --- Folder hierarchy ---
variable "top_level_folders" {
  description = "Folder cấp 1 dưới org."
  type        = list(string)
  default     = ["common", "bootstrap", "environments"]
}

variable "environment_folders" {
  description = "Folder môi trường dưới 'environments'."
  type        = list(string)
  default     = ["development", "staging", "production"]
}

# --- Org policies ---
variable "allowed_policy_member_domains" {
  description = "Customer ID được phép gán IAM (iam.allowedPolicyMemberDomains). Rỗng = không áp."
  type        = list(string)
  default     = []
}

variable "allowed_resource_locations" {
  description = "Location/value-group cho gcp.resourceLocations. Rỗng = không áp."
  type        = list(string)
  default     = []
}

# --- Logging ---
variable "log_bucket_location" {
  description = "Location bucket log archive."
  type        = string
  default     = "ASIA"
}

variable "log_retention_seconds" {
  description = "Thời gian giữ log (giây). Mặc định ~400 ngày."
  type        = number
  default     = 34560000
}

# --- Org IAM ---
variable "org_iam_bindings" {
  description = "Map role => members gán ở cấp org (ưu tiên group)."
  type        = map(list(string))
  default     = {}
}

# --- Budget ---
variable "enable_budget" {
  description = "Bật budget cảnh báo chi phí."
  type        = bool
  default     = true
}

variable "budget_amount_units" {
  description = "Hạn mức ngân sách hàng tháng."
  type        = number
  default     = 1000
}

variable "budget_currency" {
  description = "Mã tiền tệ của billing account."
  type        = string
  default     = "USD"
}

variable "labels" {
  description = "Nhãn chung."
  type        = map(string)
  default = {
    managed-by = "terraform"
    component  = "landing-zone-foundation"
  }
}
