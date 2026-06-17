# environments/

Thư mục dành cho **giai đoạn sau** (khi triển khai workload theo từng môi trường).
Hiện foundation dùng `terraform.tfvars` trực tiếp trong từng stage.

Khi có workload, mỗi môi trường (dev/staging/prod) sẽ có file biến riêng tại đây
và được nạp qua `-var-file`.
