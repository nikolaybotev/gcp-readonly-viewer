# GCP Organization Browser Role Assignment

This Terraform project assigns the `roles/browser` role at the organization level for a specified user in Google Cloud Platform.

## Prerequisites

1. **Google Cloud CLI**: Install and configure the [Google Cloud CLI](https://cloud.google.com/sdk/docs/install)
2. **Terraform**: Install [Terraform](https://www.terraform.io/downloads.html) version 1.0 or higher
3. **Authentication**: Authenticate with Google Cloud using one of these methods:
   - Run `gcloud auth application-default login`
   - Set the `GOOGLE_APPLICATION_CREDENTIALS` environment variable to point to a service account key file

## Required Permissions

To run this Terraform configuration, you need the following permissions:
- `resourcemanager.organizations.get`
- `resourcemanager.organizations.setIamPolicy`

## Setup

1. **Clone or download this project**

2. **Configure variables**:
   ```bash
   cp terraform.tfvars.example terraform.tfvars
   ```

3. **Edit `terraform.tfvars`** with your values:
   ```hcl
   organization_id = "123456789012"  # Your organization ID
   user_email      = "user@example.com"  # User email to assign the role
   ```

## Usage

1. **Initialize Terraform**:
   ```bash
   terraform init
   ```

2. **Review the planned changes**:
   ```bash
   terraform plan
   ```

3. **Apply the configuration**:
   ```bash
   terraform apply
   ```

4. **Verify the assignment**:
   ```bash
   terraform output
   ```

## What This Does

This Terraform configuration:
- Assigns the `roles/browser` role at the organization level
- The role allows the user to browse all resources in the organization
- The assignment is read-only and does not grant any modification permissions

## Browser Role Permissions

The `roles/browser` role includes the following permissions:
- `resourcemanager.projects.list`
- `resourcemanager.projects.get`
- `resourcemanager.projects.getIamPolicy`
- `serviceusage.services.list`
- `serviceusage.services.get`

## Cleanup

To remove the role assignment:
```bash
terraform destroy
```

## Variables

| Name | Description | Type | Required |
|------|-------------|------|----------|
| `organization_id` | The Google Cloud Organization ID | `string` | Yes |
| `user_email` | Email address of the user to assign the role | `string` | Yes |

## Outputs

| Name | Description |
|------|-------------|
| `organization_id` | The organization ID where the role was assigned |
| `organization_name` | The name of the organization |
| `organization_domain` | The domain of the organization |
| `assigned_user` | The user who was assigned the browser role |
| `assigned_role` | The role that was assigned at the organization level |
