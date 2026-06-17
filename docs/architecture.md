# Kiến trúc – GCP Landing Zone

## Tổng quan
Landing zone tách theo **stage** để giảm blast radius và cho phép "1 lệnh apply" ở mỗi tầng:

```
stage 00 bootstrap  ->  stage 01 foundation  ->  (sau) stage 02 shared-services -> workload
   (local->GCS state)     (org policy, folders,        (Shared VPC...)
                            logging, IAM, budget)
```

## Sơ đồ tổ chức
```mermaid
graph TD
  ORG[Organization example.com] --> OP[Org Policies]
  ORG --> FB[Folder: bootstrap]
  ORG --> FC[Folder: common]
  ORG --> FE[Folder: environments]
  FB --> SEED[seed project + TF state + TF SA]
  FC --> LOG[logging project + log archive bucket]
  FE --> DEV[development]
  FE --> STG[staging]
  FE --> PRD[production]
  ORG -. aggregated sink .-> LOG
```

## Ánh xạ Well-Architected Framework
| Trụ cột | Hiện thực |
|---|---|
| Operational Excellence | IaC toàn bộ, tách stage, aggregated log sink, runbook |
| Security/Privacy/Compliance | Org policies, IAM theo group + least privilege, không SA key (impersonation), audit log tập trung |
| Reliability | State versioning + prevent_destroy, tách stage, folder phân tách môi trường |
| Cost Optimization | Budget + alert, bắt buộc labels, giới hạn vùng |
| Performance | Region gần người dùng, khung Shared VPC (Flow Logs, private access) |
| Sustainability | Ưu tiên region carbon thấp, dọn tài nguyên qua IaC |

## Quyết định thiết kế chính
- **Custom module** (không fork) để kiểm soát và không kế thừa nợ kỹ thuật.
- **Tách bootstrap/foundation** thay vì 1 state khổng lồ → an toàn khi thay đổi.
- **Workload-neutral**: foundation không khóa GKE/Compute; bổ sung sau.
- **Hybrid để mở**: thêm module HA VPN/Interconnect khi cần nối on-prem.
