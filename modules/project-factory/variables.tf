variable "name" {
  description = "Tên hiển thị của project."
  type        = string
}

variable "project_id" {
  description = "Project ID (duy nhất toàn cầu)."
  type        = string
}

variable "billing_account" {
  description = "Billing Account ID gắn cho project (vd: ABCDEF-123456-7890AB)."
  type        = string
}

variable "org_id" {
  description = "Organization ID. Dùng khi project nằm trực tiếp dưới org (không có folder)."
  type        = string
  default     = null
}

variable "folder_id" {
  description = "Folder ID (folders/123...) chứa project. Ưu tiên hơn org_id."
  type        = string
  default     = null
}

variable "activate_apis" {
  description = "Danh sách Google API cần bật."
  type        = list(string)
  default     = []
}

variable "disable_default_network" {
  description = "Xóa default network sau khi tạo (WAF Security)."
  type        = bool
  default     = true
}

variable "labels" {
  description = "Nhãn gắn cho project (bắt buộc có cost-center, env...)."
  type        = map(string)
  default     = {}
}
