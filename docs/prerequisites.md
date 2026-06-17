# Tiền điều kiện

## Quyền & tài khoản
- Có **Organization** trên Google Cloud (gắn với Cloud Identity/Workspace).
- Có **Billing Account** và quyền `roles/billing.admin`.
- User/group chạy bootstrap cần (tạm thời) quyền cấp org:
  - `roles/resourcemanager.organizationAdmin`
  - `roles/resourcemanager.projectCreator`
  - `roles/billing.admin`
  - `roles/orgpolicy.policyAdmin`
- Tạo sẵn các Google Group quản trị, ví dụ:
  - `gcp-org-admins@example.com`
  - `gcp-platform@example.com`

## Công cụ
- Terraform >= 1.7
- gcloud SDK: `gcloud auth application-default login`

## Thông tin cần điền vào tfvars
| Biến | Ví dụ | Lấy ở đâu |
|---|---|---|
| `org_id` | 123456789012 | `gcloud organizations list` |
| `billing_account` | ABCDEF-123456-7890AB | `gcloud billing accounts list` |
| `prefix` | example | tự đặt |
| `project_suffix` | a1b2 | tự sinh ngẫu nhiên (duy nhất) |
| `default_region` | asia-northeast1 | chọn vùng gần người dùng |

## API cần bật (bootstrap tự bật trong seed project)
cloudresourcemanager, cloudbilling, iam, serviceusage, orgpolicy, logging, storage, billingbudgets.
