# Stage 00 – Bootstrap

Dựng nền tảng tối thiểu để Terraform tự quản lý chính nó.

Tạo ra:
- Seed/admin project (dưới org).
- GCS bucket lưu Terraform state (versioning + prevent_destroy).
- Terraform Admin SA + quyền cấp org (folderAdmin, projectCreator, orgpolicy.policyAdmin, logging.configWriter) và `billing.user`.
- Cho phép nhóm admin impersonate SA.

## Chạy lần đầu (local state → migrate GCS)
```bash
cp terraform.tfvars.example terraform.tfvars   # điền giá trị thật
terraform init
terraform apply

# Lấy tên bucket:
terraform output state_bucket

# Đổi backend sang GCS rồi migrate:
cp backend.tf.gcs backend.tf                    # sửa <STATE_BUCKET> = tên bucket ở trên
terraform init -migrate-state
```

Hoặc dùng wrapper ở repo gốc: `make bootstrap`.
