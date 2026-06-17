# GCP Landing Zone (Terraform IaC)

> Ngôn ngữ: Tiếng Việt (file này) | [日本語](README.jp.md)


Template IaC dựng **nền tảng (landing zone)** trên Google Cloud theo **Well-Architected Framework**,
chuẩn bị đưa hạ tầng on-premise lên cloud.

> Phạm vi giai đoạn 1: **Bootstrap + Foundation**. Workload và kết nối hybrid để mở (có khung sẵn).
> Đây là **template** — điền giá trị thật vào `terraform.tfvars` trước khi chạy.

## Cấu trúc
```
modules/        # module tái sử dụng (tự xây)
  tf-state-backend, project-factory, org-policies, folder-hierarchy,
  logging-sink, iam-bindings, billing-budget, network
stages/
  00-bootstrap        # seed project + GCS state + Terraform SA
  01-foundation       # org policies, folders, logging, IAM, budget
  02-shared-services  # (khung) Shared VPC cho giai đoạn sau
environments/   # biến theo môi trường (giai đoạn workload)
docs/           # prerequisites, architecture, runbook
Makefile        # wrapper "1 lệnh"
```

## Bắt đầu nhanh
```bash
# 0. Tiền điều kiện: xem docs/prerequisites.md, gcloud auth application-default login

# 1. Bootstrap (1 lần)
cd stages/00-bootstrap
cp terraform.tfvars.example terraform.tfvars   # điền org_id, billing_account...
terraform init && terraform apply
terraform output state_bucket                  # đổi backend.tf.gcs -> backend.tf, migrate
cp backend.tf.gcs backend.tf && terraform init -migrate-state

# 2. Foundation
cd ../01-foundation
# backend.tf: bucket = <state_bucket ở trên>
cp terraform.tfvars.example terraform.tfvars
terraform init && terraform apply
```
Hoặc: `make bootstrap` rồi `make apply`.

## Tài liệu
- [docs/prerequisites.md](docs/prerequisites.md) – tiền điều kiện & quyền
- [docs/architecture.md](docs/architecture.md) – kiến trúc & ánh xạ WAF
- [docs/runbook.md](docs/runbook.md) – quy trình vận hành
- [PLAN.md](PLAN.md) – kế hoạch tổng thể

## Lưu ý an toàn
- State bucket bật `prevent_destroy`.
- Org policy áp toàn org có thể chặn tài nguyên hiện hữu — test ở folder dev trước.
- Không chạy `terraform destroy` ở bootstrap/foundation trong môi trường thật.
