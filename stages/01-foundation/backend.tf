# Thay <STATE_BUCKET> bằng tên bucket từ output của stage 00-bootstrap.
terraform {
  backend "gcs" {
    bucket = "<STATE_BUCKET>"
    prefix = "foundation"
  }
}
