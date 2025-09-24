variable "organization_id" {
  description = "The organization ID where the browser role will be assigned"
  type        = string
}

variable "user_email" {
  description = "The email address of the user to assign the browser role to"
  type        = string
  validation {
    condition     = can(regex("^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\\.[a-zA-Z]{2,}$", var.user_email))
    error_message = "The user_email must be a valid email address."
  }
}
