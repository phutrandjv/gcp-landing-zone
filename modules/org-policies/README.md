# Module: org-policies

Áp bộ Org Policy (constraint) cốt lõi theo Security Foundations Blueprint, ở cấp `organizations/` hoặc `folders/`.

Yêu cầu: bật API `orgpolicy.googleapis.com` và SA có role `roles/orgpolicy.policyAdmin`.

Mặc định bật:
- `iam.disableServiceAccountKeyCreation`
- `compute.skipDefaultNetworkCreation`
- `compute.requireOsLogin`
- `compute.vmExternalIpAccess` (deny)
- `sql.restrictPublicIp`
- `storage.uniformBucketLevelAccess`

Tùy chọn (truyền list để bật):
- `allowed_policy_member_domains` (directory customer IDs)
- `allowed_resource_locations`

> Lưu ý: `iam.allowedPolicyMemberDomains` nhận **Customer ID** chứ không phải tên domain.
