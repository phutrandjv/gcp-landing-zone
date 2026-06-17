variable "billing_account" {
  description = "Billing Account ID."
  type        = string
}

variable "display_name" {
  description = "Tên hiển thị của budget."
  type        = string
  default     = "org-monthly-budget"
}

variable "amount_units" {
  description = "Hạn mức ngân sách (đơn vị nguyên, theo currency_code)."
  type        = number
}

variable "currency_code" {
  description = "Mã tiền tệ (vd USD, JPY, VND). Nên trùng tiền tệ của billing account."
  type        = string
  default     = "USD"
}

variable "threshold_percents" {
  description = "Các ngưỡng cảnh báo theo % ngân sách."
  type        = list(number)
  default     = [0.5, 0.8, 1.0]
}

variable "monitoring_notification_channels" {
  description = "Danh sách Cloud Monitoring notification channel ID để gửi cảnh báo."
  type        = list(string)
  default     = []
}
