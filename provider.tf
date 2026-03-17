terraform {
  required_providers {
    azurerm = {
      source  = "hashicorp/azurerm"
      version = "~> 3.0" # Use ~> 4.0 if you are on the latest major version
    }
  }
}

provider "azurerm" {
  features {
    key_vault {
      purge_soft_delete_on_destroy    = true
      recover_soft_deleted_key_vaults = true
    }
  }
  # Forces Terraform to use your logged-in Entra ID token
  storage_use_azuread = true 
}

# Grabs your active Azure CLI session details
data "azurerm_client_config" "current" {}