variable "project_id" {
  description = "Project chứa GCS bucket lưu Terraform state."
  type        = string
}

variable "name" {
  description = "Tên bucket lưu state (phải duy nhất toàn cầu)."
  type        = string
}

variable "location" {
  description = "Location của bucket (region hoặc multi-region)."
  type        = string
  default     = "ASIA"
}

variable "force_destroy" {
  description = "Cho phép xóa bucket dù còn object. Mặc định false để an toàn."
  type        = bool
  default     = false
}

variable "lifecycle_keep_versions" {
  description = "Số bản version cũ giữ lại của object state."
  type        = number
  default     = 10
}

variable "labels" {
  description = "Nhãn gắn cho bucket."
  type        = map(string)
  default     = {}
}
