variable "org_id" {
  description = "Organization ID để gán IAM (organization-level)."
  type        = string
}

variable "bindings" {
  description = "Map role => danh sách member. Ưu tiên dùng group (group:...)."
  type        = map(list(string))
  default     = {}
}
