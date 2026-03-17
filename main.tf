resource "azurerm_resource_group" "rg" {
  name     = "akash-rg"
  location = "westindia"
}

# Identity used to securely connect the Storage Account to the Key Vault
resource "azurerm_user_assigned_identity" "storage_identity" {
  name                = "uai-akash-storage"
  resource_group_name = azurerm_resource_group.rg.name
  location            = azurerm_resource_group.rg.location
}

# Generates a random suffix for globally unique names
resource "random_id" "suffix" {
  byte_length = 3
}