# Kế hoạch triển khai – GCP Landing Zone (Bootstrap + Foundation)

> Dự án: IaC bằng Terraform để dựng nền tảng (landing zone) cho công ty trên GCP, chuẩn bị đưa hạ tầng on-premise lên cloud.
> Phương châm: **custom module tự xây**, bám **Well-Architected Framework (WAF)** của Google, đẩy lên GitHub.

---

## 1. Phạm vi đã chốt

| Hạng mục | Quyết định |
|---|---|
| Foundation | Custom module tự xây (không fork, không dùng FAST) |
| Phạm vi giai đoạn 1 | **Chỉ Bootstrap + Foundation** (org policies, folders, state backend, IAM, log sink, billing). Workload làm sau. |
| Kết nối hybrid on-prem | Chưa làm (để mở, thêm module VPN/Interconnect sau) |
| Workload platform | Trung lập – chưa khóa GKE/Compute/Cloud SQL |
| Mục tiêu vận hành | `terraform apply` 1 lệnh dựng được toàn bộ foundation lên org |

**Ngoài phạm vi giai đoạn 1** (ghi nhận để làm sau): hybrid networking, GKE/Compute/Cloud SQL, CI/CD pipeline app, data platform, DR multi-region.

---

## 2. Vấn đề "1 lệnh apply" và cách xử lý

Yêu cầu *"terraform 1 lệnh apply lên org luôn"* gặp bài toán **con gà – quả trứng** kinh điển của Terraform trên GCP:

- Để lưu state tập trung cần **GCS bucket**.
- Nhưng bucket đó lại nằm trong **seed project** mà Terraform phải tạo ra.
- Tức là không thể có remote backend ngay từ lần apply đầu tiên.

**Giải pháp chọn: Bootstrap với local state rồi tự migrate sang GCS.**

1. `stage 0 – bootstrap` chạy với **local backend**: tạo seed project, bật API, tạo GCS state bucket (versioning + bật `prevent_destroy`), tạo Terraform Service Account + WIF cho GitHub Actions.
2. Sau apply lần đầu, chạy `terraform init -migrate-state` (script `make bootstrap` lo việc này) để đẩy state local lên chính bucket vừa tạo.
3. Từ đó về sau, `stage 1 – foundation` và mọi stage khác **đều dùng remote backend GCS**, và có thể `terraform apply` 1 lệnh.

Để giữ trải nghiệm "1 lệnh" cho người dùng, ta gói lại bằng **Makefile**:

```bash
make bootstrap   # chỉ chạy 1 lần đầu cho org mới: tạo backend + migrate state
make plan        # plan toàn bộ foundation
make apply       # apply toàn bộ foundation (1 lệnh)
```

> Khuyến nghị: KHÔNG cố nhồi tất cả vào 1 root state khổng lồ. Tách bootstrap riêng là best-practice (blast radius nhỏ, dễ rollback). "1 lệnh" đạt được ở tầng wrapper, không phải ở tầng 1 state duy nhất.

---

## 3. Cấu trúc thư mục repo

```
gcp-landing-zone/
├── README.md
├── PLAN.md                      # tài liệu này
├── Makefile                     # wrapper "1 lệnh"
├── .github/
│   └── workflows/
│       ├── terraform-plan.yml   # plan tự động trên PR (WIF, không dùng key)
│       └── terraform-apply.yml  # apply khi merge vào main
├── .pre-commit-config.yaml      # fmt, validate, tflint, tfsec/checkov
│
├── modules/                     # MODULE TỰ XÂY, tái sử dụng
│   ├── org-policies/            # constraints cấp org (WAF Security)
│   ├── folder-hierarchy/        # cây folder + IAM theo folder
│   ├── project-factory/         # tạo project chuẩn (labels, API, budget, SA)
│   ├── tf-state-backend/        # GCS bucket cho state
│   ├── logging-sink/            # aggregated log sink → bucket/BQ (WAF Ops)
│   ├── iam-bindings/            # gán role theo group (least privilege)
│   ├── billing-budget/          # budget + alert (WAF Cost)
│   └── vpc-host/                # Shared VPC host (khung sẵn, dùng giai đoạn sau)
│
├── stages/                      # ROOT MODULE theo từng tầng
│   ├── 00-bootstrap/            # local→remote state, seed project, TF SA, WIF
│   ├── 01-foundation/           # org policies, folders, log sink, billing
│   └── 02-shared-services/      # (khung) Shared VPC, DNS, Artifact Registry
│
├── environments/                # biến đầu vào theo môi trường (giai đoạn sau)
│   ├── dev.tfvars
│   ├── test.tfvars
│   └── prod.tfvars
│
└── docs/
    ├── architecture.md          # sơ đồ kiến trúc + giải thích WAF
    ├── runbook.md               # quy trình apply/rollback
    └── prerequisites.md         # checklist trước khi chạy
```

**Quy ước:** module trong `modules/` không hardcode giá trị; mọi tham số qua `variables.tf`. Mỗi module có `README.md`, `variables.tf`, `outputs.tf`, `versions.tf`.

---

## 4. Cây tài nguyên Foundation (giai đoạn 1)

```
Organization (example.com)
├── Org Policies (constraints toàn org)
├── Folder: bootstrap        → chứa seed/admin project
├── Folder: common           → log, monitoring, billing, security
├── Folder: environments
│   ├── Folder: development
│   ├── Folder: staging
│   └── Folder: production
└── Folder: (mở rộng sau: shared-infra, data...)
```

Hierarchy folder dựng sẵn để giai đoạn sau chỉ việc thả project/workload vào, không phải tái cấu trúc.

---

## 5. Bám 6 trụ cột Well-Architected Framework

| Trụ cột WAF | Hiện thực trong foundation |
|---|---|
| **Operational Excellence** | IaC toàn bộ; CI/CD plan-on-PR + apply-on-merge; aggregated log sink; runbook; pre-commit. |
| **Security, Privacy & Compliance** | Org policies (chặn SA key, ràng buộc location, chặn public IP, OS Login, uniform bucket access); IAM theo **group** + least privilege; Terraform SA dùng **Workload Identity Federation** (không tạo key); bật audit log; KMS sẵn sàng. |
| **Reliability** | State backend GCS có versioning + `prevent_destroy`; tách stage giảm blast radius; folder hierarchy tách môi trường; cấu trúc sẵn cho multi-region về sau. |
| **Cost Optimization** | Module billing-budget + alert theo project/folder; bắt buộc labels (cost center) qua project-factory; org policy giới hạn vùng/loại máy. |
| **Performance Optimization** | Chuẩn hóa vùng (region) gần người dùng; khung Shared VPC để tối ưu network; (đi sâu khi có workload). |
| **Sustainability** | Ưu tiên region carbon thấp; labels theo dõi; dọn tài nguyên qua IaC. |

> Tham chiếu: Google Cloud Architecture Framework + Security Foundations Blueprint. Các org policy và pattern IAM-by-group là khuyến nghị cốt lõi của blueprint.

---

## 6. Org Policies khởi điểm (đề xuất)

- `iam.disableServiceAccountKeyCreation` = true (ép dùng WIF)
- `iam.allowedPolicyMemberDomains` = chỉ domain công ty (chặn external)
- `compute.vmExternalIpAccess` = deny (chặn public IP mặc định)
- `compute.requireOsLogin` = true
- `gcp.resourceLocations` = giới hạn vùng (vd: asia-northeast1/asia-southeast1)
- `storage.uniformBucketLevelAccess` = true
- `sql.restrictPublicIp` = true
- `compute.skipDefaultNetworkCreation` = true

(Áp ở cấp org, có thể nới lỏng ở folder dev khi cần.)

---

## 7. Các giai đoạn thực hiện

### Phase 0 – Chuẩn bị (thủ công, 1 lần)
- Có Organization, Billing Account, và một user/group có quyền `Organization Admin` + `Billing Account Admin`.
- Cài Terraform >= 1.7, gcloud SDK; `gcloud auth application-default login`.
- Tạo group quản trị nền tảng trên Google Workspace (vd `gcp-org-admins@`, `gcp-billing-admins@`).
- → Output: `docs/prerequisites.md`.

### Phase 1 – Bootstrap (`stages/00-bootstrap`)
- Module: `tf-state-backend`, `project-factory` (seed project), IAM cho Terraform SA, WIF cho GitHub.
- Chạy `make bootstrap` (local state → migrate GCS).
- → Output: GCS state bucket, Terraform SA, WIF provider, seed project.

### Phase 2 – Foundation (`stages/01-foundation`)
- Module: `org-policies`, `folder-hierarchy`, `logging-sink`, `billing-budget`, `iam-bindings`.
- Remote backend, `make apply`.
- → Output: org policies, cây folder, log sink tập trung, budget alert.

### Phase 3 – CI/CD & chất lượng
- GitHub Actions: plan trên PR, apply khi merge `main` (qua WIF, không key).
- pre-commit: `terraform fmt`, `validate`, `tflint`, `tfsec`/`checkov`.
- Branch protection + bắt buộc review.

### Phase 4 – Tài liệu & bàn giao
- `docs/architecture.md` (kèm sơ đồ), `docs/runbook.md`, README.
- Review theo checklist WAF.

### (Sau giai đoạn 1) Phase 5+ – Mở rộng
- `02-shared-services`: Shared VPC, Cloud DNS, Artifact Registry.
- Hybrid: module HA VPN / Interconnect khi cần nối on-prem.
- Workload: GKE / Compute / Cloud SQL theo quyết định sau.

---

## 8. Tham chiếu từ các repo đã thu thập

| Repo | Lấy gì để tham khảo |
|---|---|
| GoogleCloudPlatform/cloud-foundation-fabric | Chuẩn module, naming, org-policy factory, pattern stage |
| ollionorg/gcp-landing-zone | Cách tổ chức folder/env, project factory |
| belgacem-io/gcp-landing-zone | Bootstrap + WIF cho CI/CD |
| Merlin-Studio/GCP-Healthcare-Example & gcp-landing-zone-2026 | Pattern compliance/healthcare (hữu ích cho công ty) |
| sontxdev04, UriKatsirPrivate | Đối chiếu cấu trúc tối giản |

> Ta **học pattern**, viết lại module của riêng mình (không fork) để kiểm soát và không kế thừa nợ kỹ thuật.

---

## 9. Tiền điều kiện & rủi ro (cần xác nhận trước khi code)

**Cần bạn cung cấp / xác nhận:**
1. **Organization ID** và **domain** (example.com?).
2. **Billing Account ID** và quyền gán billing.
3. Tài khoản/group có quyền **Org Admin** để apply.
4. **Region chính** (gợi ý `asia-northeast1` Tokyo cho công ty Nhật, hoặc `asia-southeast1` cho VN team?).
5. **Prefix đặt tên** project/bucket (vd `example-`).
6. GitHub org/repo đích để cấu hình WIF.

**Rủi ro cần lưu ý:**
- Org policy áp toàn org có thể chặn tài nguyên đang tồn tại → áp ở folder trước, mở rộng dần.
- `terraform destroy` ở foundation rất nguy hiểm → bật `prevent_destroy` cho state bucket & tài nguyên gốc.
- Một state cho cả org = blast radius lớn → vì vậy tách stage.

---

## 10. Bước tiếp theo

Sau khi bạn xác nhận mục 9, tôi sẽ:
1. Scaffold toàn bộ cây thư mục + `versions.tf`/`providers.tf`.
2. Viết module `tf-state-backend` + `project-factory` + `00-bootstrap`.
3. Viết `01-foundation` (org-policies, folder-hierarchy, logging, billing).
4. Thêm Makefile, GitHub Actions (WIF), pre-commit.
5. Khởi tạo git, commit theo từng phase, đẩy lên GitHub.
