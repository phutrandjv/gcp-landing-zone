variable "project_id" {
  description = "Host project cho Shared VPC."
  type        = string
}

variable "network_name" {
  description = "Tên VPC."
  type        = string
  default     = "lz-shared-vpc"
}

variable "enable_shared_vpc_host" {
  description = "Bật project này làm Shared VPC host."
  type        = bool
  default     = true
}

variable "subnets" {
  description = "Danh sách subnet."
  type = list(object({
    name          = string
    region        = string
    ip_cidr_range = string
  }))
  default = []
}
