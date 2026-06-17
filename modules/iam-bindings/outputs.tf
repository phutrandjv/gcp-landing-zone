output "applied_bindings" {
  description = "Danh sách binding đã áp (role|member)."
  value       = keys(google_organization_iam_member.this)
}
