# Budget + cảnh báo theo ngưỡng % cho billing account.
# WAF: Cost Optimization.
resource "google_billing_budget" "this" {
  billing_account = var.billing_account
  display_name    = var.display_name

  amount {
    specified_amount {
      currency_code = var.currency_code
      units         = tostring(var.amount_units)
    }
  }

  dynamic "threshold_rules" {
    for_each = var.threshold_percents
    content {
      threshold_percent = threshold_rules.value
      spend_basis       = "CURRENT_SPEND"
    }
  }

  dynamic "all_updates_rule" {
    for_each = length(var.monitoring_notification_channels) > 0 ? [1] : []
    content {
      monitoring_notification_channels = var.monitoring_notification_channels
      disable_default_iam_recipients   = false
    }
  }
}
