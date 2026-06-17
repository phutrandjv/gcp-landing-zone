# Module: tf-state-backend

Tạo GCS bucket dùng làm Terraform remote backend.

- Bật **versioning** và **lifecycle** giữ N version (mặc định 10) → khôi phục state khi lỡ tay.
- `uniform_bucket_level_access` + `public_access_prevention=enforced` → an toàn.
- `prevent_destroy=true` → chặn `terraform destroy` xóa nhầm bucket state.

## Dùng
```hcl
module "state_backend" {
  source     = "../../modules/tf-state-backend"
  project_id = "example-seed-xxxx"
  name       = "example-tf-state"
  location   = "ASIA"
}
```
