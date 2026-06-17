# Thay <STATE_BUCKET> bằng bucket state từ stage 00-bootstrap.
terraform {
  backend "gcs" {
    bucket = "<STATE_BUCKET>"
    prefix = "shared-services"
  }
}
