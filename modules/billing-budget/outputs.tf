output "budget_name" {
  description = "Resource name của budget."
  value       = google_billing_budget.this.name
}
