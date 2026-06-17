# Lần apply ĐẦU TIÊN dùng local backend (chưa có bucket state).
# Sau khi apply tạo xong bucket, đổi sang backend "gcs" (xem backend.tf.gcs)
# rồi chạy: terraform init -migrate-state
terraform {
  backend "local" {}
}
