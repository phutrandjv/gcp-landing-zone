# Stage 01 – Foundation

Áp các thiết lập nền tảng cấp tổ chức:
- **Org policies** (chặn SA key, OS Login, no external IP, no public SQL, uniform bucket access, giới hạn vùng...).
- **Cây folder**: common / bootstrap / environments(dev,staging,prod).
- **Logging**: project log riêng + bucket archive + aggregated org sink (audit log).
- **IAM cấp org** theo group.
- **Budget** cảnh báo chi phí.

## Chạy
```bash
# Sửa backend.tf: bucket = <state_bucket từ stage 00>
cp terraform.tfvars.example terraform.tfvars   # điền giá trị thật
terraform init
terraform plan
terraform apply
```
Hoặc dùng wrapper: `make plan` / `make apply`.
