# Module: project-factory

Tạo project GCP chuẩn hóa: gắn billing, bật API, gắn nhãn, không tạo default network.

- Đặt dưới `folder_id` (ưu tiên) hoặc `org_id`.
- `activate_apis`: danh sách API bật sẵn.
- `labels`: bắt buộc dùng để theo dõi chi phí (WAF Cost).
