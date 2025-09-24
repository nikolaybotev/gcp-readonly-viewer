# Data source to get the current organization
data "google_organization" "current" {
  organization = var.organization_id
}

# IAM binding to assign the Browser role at organization level
resource "google_organization_iam_binding" "browser_role" {
  org_id  = var.organization_id
  role    = "roles/browser"

  members = [
    "user:${var.user_email}",
  ]
}

resource "google_organization_iam_binding" "reader_role" {
  org_id  = var.organization_id
  role    = "roles/reader"

  members = [
    "user:${var.user_email}",
  ]
}
