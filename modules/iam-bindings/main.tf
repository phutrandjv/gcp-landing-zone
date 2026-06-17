# Gán IAM cấp org theo nhóm (least privilege, ưu tiên group thay vì user).
# WAF: Security, Privacy & Compliance.
locals {
  flattened = flatten([
    for role, members in var.bindings : [
      for m in members : {
        key    = "${role}|${m}"
        role   = role
        member = m
      }
    ]
  ])
  bindings_map = { for b in local.flattened : b.key => b }
}

resource "google_organization_iam_member" "this" {
  for_each = local.bindings_map
  org_id   = var.org_id
  role     = each.value.role
  member   = each.value.member
}
