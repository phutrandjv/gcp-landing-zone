variable "parent" {
  description = "Parent gốc: organizations/123456 hoặc folders/123456."
  type        = string
}

variable "top_level_folders" {
  description = "Danh sách folder cấp 1 dưới parent. Nên gồm 'environments' nếu dùng environment_folders."
  type        = list(string)
  default     = ["common", "bootstrap", "environments"]
}

variable "environment_folders" {
  description = "Danh sách folder con đặt dưới folder 'environments'."
  type        = list(string)
  default     = ["development", "staging", "production"]
}

variable "environments_parent_key" {
  description = "Tên folder cấp 1 dùng làm cha cho environment_folders."
  type        = string
  default     = "environments"
}
