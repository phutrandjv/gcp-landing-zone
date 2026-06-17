# Stage 02 – Shared Services (khung)

**Chưa thuộc phạm vi giai đoạn 1.** Đây là khung sẵn để dùng khi bắt đầu chuẩn bị mạng cho workload:
- Host project cho Shared VPC.
- VPC + subnet (VPC Flow Logs, private Google access).

Khi cần: điền `shared_folder_id` (từ output stage 01), khai báo `subnets`, rồi `terraform apply`.
Mở rộng tiếp: Cloud NAT, Cloud DNS, Artifact Registry, kết nối hybrid (HA VPN/Interconnect).
