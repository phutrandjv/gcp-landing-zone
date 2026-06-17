variable "org_id" {
  description = "Organization ID để tạo aggregated sink."
  type        = string
}

variable "name" {
  description = "Tên sink."
  type        = string
  default     = "org-audit-sink"
}

variable "destination_bucket" {
  description = "Tên GCS bucket đích nhận log (không kèm gs://)."
  type        = string
}

variable "filter" {
  description = "Log filter. Mặc định lấy toàn bộ audit log."
  type        = string
  default     = "logName:\"cloudaudit.googleapis.com\""
}

variable "include_children" {
  description = "Gom log của mọi project/folder con."
  type        = bool
  default     = true
}
