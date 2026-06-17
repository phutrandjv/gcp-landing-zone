variable "parent" {
  description = "Phạm vi áp policy: organizations/123456 hoặc folders/123456."
  type        = string
}

variable "disable_sa_key_creation" {
  description = "Chặn tạo Service Account key (ép dùng Workload Identity)."
  type        = bool
  default     = true
}

variable "disable_default_network_creation" {
  description = "Chặn tự tạo default network khi tạo project mới."
  type        = bool
  default     = true
}

variable "require_os_login" {
  description = "Bắt buộc OS Login cho VM."
  type        = bool
  default     = true
}

variable "disable_vm_external_ip" {
  description = "Chặn gán external IP cho VM."
  type        = bool
  default     = true
}

variable "restrict_sql_public_ip" {
  description = "Chặn Cloud SQL có public IP."
  type        = bool
  default     = true
}

variable "uniform_bucket_level_access" {
  description = "Bắt buộc uniform bucket-level access cho mọi GCS bucket."
  type        = bool
  default     = true
}

variable "allowed_policy_member_domains" {
  description = "Danh sách Customer ID (directoryCustomerId) được phép gán IAM. Rỗng = không áp."
  type        = list(string)
  default     = []
}

variable "allowed_resource_locations" {
  description = "Danh sách location/value-group được phép tạo tài nguyên. Rỗng = không áp."
  type        = list(string)
  default     = []
}
