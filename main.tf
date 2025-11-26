terraform {
  required_version = ">= 1.6.0"

  required_providers {
    btp = {
      source  = "SAP/btp"
      version = "~> 1.4"
    }
  }
}

provider "btp" {
  globalaccount = var.globalaccount_id
  username      = var.btp_username
  password      = var.btp_password
}

resource "btp_subaccount" "playground" {
  name      = var.subaccount_display_name
  region    = var.subaccount_region
  subdomain = var.subaccount_subdomain

  labels = {
    environment = ["playground"]
    managed_by  = ["terraform"]
  }
}

output "subaccount_id" {
  description = "GUID of the SAP BTP subaccount that was created."
  value       = btp_subaccount.playground.id
}

