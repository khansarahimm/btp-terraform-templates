variable "globalaccount_id" {
  description = "Global account subdomain (the value shown in the cockpit URL)."
  type        = string
}

variable "btp_username" {
  description = "User name (usually an email) with permissions to administer the global account."
  type        = string
}

variable "btp_password" {
  description = "Password for the BTP user; consider using environment variables instead."
  type        = string
  sensitive   = true
}

variable "subaccount_display_name" {
  description = "Human readable name for the subaccount to provision."
  type        = string
  default     = "btp-terraform-playground"
}

variable "subaccount_region" {
  description = "Region where the subaccount should live (e.g., eu10, us10)."
  type        = string
}

variable "subaccount_subdomain" {
  description = "Unique subdomain for the new subaccount."
  type        = string
}

