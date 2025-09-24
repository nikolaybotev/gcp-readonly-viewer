output "organization_id" {
  description = "The organization ID where the browser role was assigned"
  value       = var.organization_id
}

output "organization_name" {
  description = "The name of the organization"
  value       = data.google_organization.current.name
}

output "organization_domain" {
  description = "The domain of the organization"
  value       = data.google_organization.current.domain
}

output "assigned_user" {
  description = "The user who was assigned the browser role"
  value       = var.user_email
}

output "assigned_role" {
  description = "The role that was assigned at the organization level"
  value       = "roles/browser"
}
