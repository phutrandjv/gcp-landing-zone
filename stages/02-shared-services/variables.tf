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
  description = "Hậu tố ngẫu nhiên."
  type        = string
}

variable "default_region" {
  description = "Region mặc định."
  type        = string
  default     = "asia-northeast1"
}

variable "shared_folder_id" {
  description = "Folder ID dạng số chứa host project. Lấy từ output top_level_folders['common'] của stage 01."
  type        = string
}

variable "subnets" {
  description = "Danh sách subnet cho Shared VPC."
  type = list(object({
    name          = string
    region        = string
    ip_cidr_range = string
  }))
  default = []
}

variable "labels" {
  description = "Nhãn chung."
  type        = map(string)
  default = {
    managed-by = "terraform"
    component  = "landing-zone-shared-services"
  }
}
