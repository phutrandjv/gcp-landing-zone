# Module: logging-sink

Tạo aggregated **organization log sink** đẩy log (mặc định audit log) về một GCS bucket tập trung, và cấp quyền ghi cho writer identity của sink.

Yêu cầu: SA có `roles/logging.configWriter` ở cấp org, bucket đích đã tồn tại.
