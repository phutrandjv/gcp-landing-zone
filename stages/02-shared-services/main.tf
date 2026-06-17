# =========================================================================
# STAGE 02 - SHARED SERVICES  (KHUNG / SKELETON cho giai đoạn sau)
# Host project + Shared VPC. Chưa thuộc phạm vi giai đoạn 1.
# Chỉ apply khi bắt đầu chuẩn bị mạng cho workload.
# =========================================================================

module "host_project" {
  source          = "../../modules/project-factory"
  name            = "${var.prefix}-net-host"
  project_id      = "${var.prefix}-net-host-${var.project_suffix}"
  billing_account = var.billing_account
  folder_id       = var.shared_folder_id
  activate_apis   = ["compute.googleapis.com", "dns.googleapis.com"]
  labels          = var.labels
}

module "shared_vpc" {
  source                 = "../../modules/network"
  project_id             = module.host_project.project_id
  network_name           = "${var.prefix}-shared-vpc"
  enable_shared_vpc_host = true
  subnets                = var.subnets
}
