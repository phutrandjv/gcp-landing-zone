# Runbook – Vận hành Landing Zone

## Thứ tự triển khai
1. `stages/00-bootstrap` (1 lần) → tạo state backend + Terraform SA.
2. `stages/01-foundation` → org policies, folders, logging, IAM, budget.
3. (Sau) `stages/02-shared-services` → Shared VPC.

## Triển khai lần đầu
```bash
# 1. Bootstrap
cd stages/00-bootstrap
cp terraform.tfvars.example terraform.tfvars   # điền giá trị
terraform init && terraform apply
terraform output state_bucket                  # ghi lại tên bucket
cp backend.tf.gcs backend.tf                   # sửa <STATE_BUCKET>
terraform init -migrate-state

# 2. Foundation
cd ../01-foundation
# sửa backend.tf: bucket = <state_bucket>
cp terraform.tfvars.example terraform.tfvars   # điền giá trị
terraform init && terraform apply
```

## Thay đổi sau này
- Sửa code/tfvars → `make plan` xem khác biệt → `make apply`.
- Mọi thay đổi qua Git + review.

## Rollback / cảnh báo
- KHÔNG `terraform destroy` ở foundation/bootstrap khi đang chạy thật.
- State bucket bật `prevent_destroy`; muốn xóa phải gỡ thủ công (cố ý).
- Org policy áp toàn org có thể chặn tài nguyên hiện có → test ở folder dev trước.

## Sự cố thường gặp
| Triệu chứng | Nguyên nhân | Xử lý |
|---|---|---|
| `Permission denied` khi tạo folder | SA thiếu folderAdmin | kiểm tra IAM cấp org của Terraform SA |
| Org policy không áp | thiếu orgpolicy API/role | bật `orgpolicy.googleapis.com`, cấp `policyAdmin` |
| Sink không ghi được log | thiếu IAM writer identity | module logging-sink tự cấp; kiểm tra bucket tồn tại |
