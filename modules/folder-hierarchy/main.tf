# Cây folder chuẩn: tách bootstrap / common / environments(dev,staging,prod).
# WAF: Security & Operational Excellence (phân tách ranh giới quản trị).
resource "google_folder" "top" {
  for_each     = toset(var.top_level_folders)
  display_name = each.value
  parent       = var.parent
}

resource "google_folder" "env" {
  for_each     = toset(var.environment_folders)
  display_name = each.value
  parent       = google_folder.top[var.environments_parent_key].name

  lifecycle {
    precondition {
      condition     = contains(var.top_level_folders, var.environments_parent_key)
      error_message = "top_level_folders phải chứa '${var.environments_parent_key}' để làm cha cho environment_folders."
    }
  }
}
